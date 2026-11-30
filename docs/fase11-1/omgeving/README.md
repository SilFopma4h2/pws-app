# Flutter-omgeving — fase 11.1

Datum: 30 november 2026. Dit document beschrijft werkelijk uitgevoerde controles. De complete commando's, omgevingsvariabelen, uitvoer en exitcodes staan in `testomgeving.json`. Het eerdere fase-11-testlog is behouden en niet overschreven.

## Oorzaak van de eerste blokkade

De gewone `flutter`-opdracht verwijst naar `/opt/homebrew/share/flutter/bin/flutter`. Bij iedere start probeert `bin/internal/update_engine_version.sh` onder andere `bin/cache/engine.stamp.tmp.*` en `bin/cache/engine.realm` te schrijven. De SDK ligt buiten de voor deze agent toegestane schrijfgebieden. Daarom stopt het shellscript met `Operation not permitted` voordat doctor, analyse of tests worden gestart.

De SDK-directory en cachebestanden zijn van dezelfde gebruiker als het proces (UID 501). De gewone UNIX-rechten geven de eigenaar schrijfrecht: directory `0755`, bestanden `0644`. Er is dus geen aangetoonde gewone eigenaars- of chmodfout. De ingestelde sandboxgrens is het relevante verschil. Er is geen `sudo`, `chmod`, `chown`, verwijdering van een lockbestand of SDK-upgrade uitgevoerd.

De directe Flutter-toolsnapshot probeert het cachebestand `lockfile` voor schrijven te openen. Dat is in de oorspronkelijke locatie eveneens buiten de toegestane schrijfgrens. `lsof` liet geen zichtbare houder zien; door de beperkte proceszichtbaarheid bewijst dit niet dat elk ander proces is uitgesloten. Er is geen bewijs gevonden dat een vastgelopen lock de oorspronkelijke fout veroorzaakt.

## Vastgestelde installatie

- SDK-metadata en een daadwerkelijk gestarte toolsnapshot melden Flutter **3.47.7 stable**.
- De rechtstreeks uitgevoerde Dart-binary meldt **Dart 3.13.5 stable, macos_arm64**.
- `uname -m` meldt `arm64` en zowel Dart als `flutter_tester` zijn ARM64-binaries. De directorynaam `darwin-x64` bewijst daarom geen verkeerde binaryarchitectuur.
- De bestaande packageconfiguratie bevat 110 verwijzingen; **77 package-roots bestaan lokaal niet**, waaronder benodigde apppackages en de lintconfiguratie.
- De oorspronkelijke `.dart_tool/package_graph.json` bestaat. Hij is niet gewijzigd.

## Veilige tijdelijke aanpak

Er is een geïsoleerde SDK-overlay, packagecache-overlay en projectkopie gemaakt in:

```text
/private/tmp/mg-fase111-env-3pfwc9r7/
```

De overlay gebruikt de bestaande binaries en bronbestanden uitsluitend voor lezen. De benodigde cachebestanden staan in een eigen schrijfbare map. Het oorspronkelijke project en de oorspronkelijke SDK zijn door dit omgevingsonderzoek niet aangepast. Alleen logdocumentatie is aan het project toegevoegd.

De projectkopie is na de laatste codewijzigingen opnieuw gesynchroniseerd met de actuele `lib/` en `test/`. De SHA-256-waarden van alle 67 Dartbestanden zijn in het JSON-log opgeslagen en kwamen bij eindcontrole overeen met de werkmap.

De eerste projectkopie faalde bij het volgen van al bestaande gebroken gegenereerde iOS-package-symlinks. De kopie is veilig hervat met behoud van de symlinks; er is niets uit het oorspronkelijke project verwijderd. Beide setupuitkomsten staan in het log.

Na het verplaatsen van de SDK-cache bleek Flutter ook `/Users/silfopma/.config/flutter/tool_state` te willen schrijven. Voor de geïsoleerde subprocessen is daarom ook `XDG_CONFIG_HOME` naar de tijdelijke map verwezen. `HOME` en de oorspronkelijke gebruikersconfiguratie zijn niet veranderd.

De toolsnapshot is direct met Dart gestart. Dat is een diagnostische werkwijze, geen permanent herstel van de gewone `flutter`-opdracht.

## Werkelijke resultaten

| Context en opdracht | Exit | Werkelijk resultaat |
|---|---:|---|
| Oorspronkelijk project: `flutter doctor -v` | 1 | Gestopt bij SDK-cacheschrijfactie; doctor zelf niet gestart. |
| Oorspronkelijk project: `flutter analyze` | 1 | Gestopt bij SDK-cacheschrijfactie; analyse zelf niet gestart. |
| Oorspronkelijk project: `flutter test` | 1 | Gestopt bij SDK-cacheschrijfactie; geen testgeval uitgevoerd. |
| Directe Dart-binary: `--version` | 0 | Dart-versie vastgesteld. |
| Tijdelijke SDK-overlay: `--version --machine` | 0 | Flutter-versie en gebruikte tijdelijke SDK-root vastgesteld. |
| Alleen SDK-cache geïsoleerd: `doctor -v` | 1 | Tweede blokkade bij gebruikersconfiguratie `tool_state`. |
| Alleen SDK-cache geïsoleerd: `pub get --offline` | 1 | Dezelfde `tool_state`-blokkade, nog vóór package-oplossing. |
| SDK-cache én configuratie geïsoleerd: `doctor -v` | 0 | Doctor is werkelijk uitgevoerd, maar meldt problemen in **vier categorieën**. Dit is geen gezonde ontwikkelomgeving. |
| SDK-cache én configuratie geïsoleerd: `pub get --offline` | 69 | `flutter_lints` ontbreekt in de cache; dependency-oplossing mislukt. Er is niets gedownload of geüpgraded. |
| Laatste projectkopie: `analyze --no-pub` | 1 | Analyse liep en gaf 473 meldingen, met ontbrekende imports en vervolgmeldingen. Geen betrouwbare schone appanalyse en geen bewijs van 473 zelfstandige codefouten. |
| Laatste projectkopie: `test --no-pub --reporter expanded` | 1 | Geen testgeval gestart: de tijdelijke kopie heeft geen gegenereerde `package_graph.json`, doordat de offline package-oplossing niet slaagde. De oorspronkelijke graph is behouden. |
| Laatste projectkopie: `build web --release --no-pub` | 1 | Om dezelfde ontbrekende graph gestopt vóór de releasebouw. Dit is alleen een bouwpoging; geen gebouwde release en geen release-runtimecontrole. |

Voor alle geïsoleerde Flutter-commando's is exact deze executable-route gebruikt, met de volledige argumenten en omgevingsvariabelen in het JSON-log:

```text
/opt/homebrew/share/flutter/bin/cache/dart-sdk/bin/dart
/opt/homebrew/share/flutter/bin/cache/flutter_tools.snapshot
--no-version-check
```

### Wat doctor daadwerkelijk meldde

Doctor voltooide zijn diagnose met exitcode 0, maar meldde problemen in vier categorieën:

1. Flutter-/hostcontrole: onder andere een geweigerde `sysctl`-aanvraag, padwaarschuwingen door de opzettelijke overlay en de melding dat gedownloade executables niet konden worden uitgevoerd.
2. Xcode: aanvullende componenten worden als niet gereed gemeld. De sandbox bemoeilijkt ook simulatorcontroles. Er zijn geen componenten geïnstalleerd.
3. Verbonden apparaten: ADB kon zijn lokale listener niet starten (`Operation not permitted`); simulator-/apparaatservices waren beperkt. Geen echt apparaat is getest.
4. Netwerk: DNS-opzoekingen voor onder meer pub.dev en opslagdiensten faalden. Er is geen werkende downloadroute vastgesteld.

De Intel-waarschuwing van Flutter moet niet als zelfstandig bewijs voor verkeerde hardware worden gebruikt: de onderliggende ARM-detectie via `sysctl` was hier geweigerd, terwijl `uname` en de gecontroleerde binaries ARM64 aangeven.

Doctoruitvoer bevatte een apparaatidentifier. In het bewaarde JSON-log is alleen dit niet-noodzakelijke identifier expliciet vervangen door `[apparaat-id weggelaten]`; versies, foutmeldingen en overige diagnose zijn behouden. De redactie staat in het log vermeld.

## Betekenis voor de proefmissie

De oorspronkelijke cacheblokkade kan voor diagnostiek veilig worden gepasseerd met een tijdelijke, schrijfbare overlay. Dat neemt de ontbrekende dependencies, DNS-beperking en apparaatbeperkingen niet weg. De gewone ontwikkelomgeving is niet gerepareerd en de app is niet volledig gevalideerd.

De **36 beperkte Dart-model-/datacontroles uit fase 11** en hun actuele herhaling staan apart van de volledige Flutter-suite. Dit omgevingsonderzoek levert geen geslaagde Flutter-testgevallen, GPS-tests, opslag-/herstarttests, apparaatproeven of release-runtimecontrole op.

Verdere herhaalde pogingen zijn gestopt toen de dependency-/netwerkblokkade was vastgesteld. Er is geen ingrijpende systeemwijziging uitgevoerd. Voor volledige validatie is een normale, complete ontwikkelomgeving nodig waar de vastgelegde dependencies beschikbaar zijn en de SDK zijn eigen cache mag bijwerken. Downloaden/herstellen van ontbrekende dependencies, Xcodecomponenten of systeemrechten mag niet stilzwijgend als deze reeds uitgevoerde stap worden gepresenteerd.
