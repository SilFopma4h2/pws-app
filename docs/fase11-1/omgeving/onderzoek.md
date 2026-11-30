# Flutter-omgeving — diagnose fase 11.1

Datum: 30 november 2026. Dit is een uitgevoerde diagnose en beperkte tijdelijke omleiding, geen permanent herstelde ontwikkelomgeving. Exacte commando's, werkmappen, omgevingsvariabelen, uitvoer en exitcodes staan in `testomgeving.json`.

## Vastgestelde oorzaak

De gewone Flutter-startscripts willen `engine.stamp.tmp.*` en `engine.realm` schrijven in `/opt/homebrew/share/flutter/bin/cache`. Die map ligt buiten de toegestane schrijfgebieden van deze sessie. De map en bestanden zijn al van dezelfde gebruikers-UID als het proces en hebben gewone Unix-schrijfrechten voor die eigenaar. Een gewone eigenaars- of chmodfout is dus niet aangetoond. De fout is `Operation not permitted`, vóór de eigenlijke doctor-, analyse- of testuitvoering.

Ook `/Users/silfopma/.config/flutter/tool_state` ligt buiten de schrijfgebieden. Nadat de cache tijdelijk was geïsoleerd, werd die tweede beperking zichtbaar. Geen van beide fouten is opgelost door rechten te verruimen of bestanden te verwijderen.

`lsof` toonde geen zichtbare houder van een cachelock. Door de beperkte zichtbaarheid van de sessie bewijst dit niet dat elk ander proces uitgesloten is. Er is geen bewijs voor een vastgelopen lock gevonden en er is geen lock verwijderd.

## Installatie en veilige tijdelijke aanpak

- De direct uitgevoerde Dart-binary meldt Dart 3.13.5 stable, macos_arm64.
- De Flutter-tool meldt in de tijdelijke omgeving Flutter 3.47.7 stable met dezelfde Dart-versie.
- De host en onderzochte Dart-/flutter_tester-binaries zijn arm64. De SDK-mapnaam `darwin-x64` alleen is dus geen bewijs van een architectuurfout.
- Er is onder `/private/tmp` een afzonderlijke SDK-/cache-overlay, pubcache-overlay en projectkopie gemaakt. SDK-onderdelen zijn hergebruikt; de schrijfbare cache en configuratie zijn geïsoleerd. `FLUTTER_ROOT`, `PUB_CACHE` en `XDG_CONFIG_HOME` verwijzen voor deze pogingen naar die tijdelijke omgeving.
- De bestaande projectkopie bevatte gebroken gegenereerde iOS-symbolische links. De eerste kopieerpoging kon die niet volgen. Daarna zijn de links als links behouden, zonder de oorspronkelijke bestanden te veranderen. Dit is geregistreerd in de setupgeschiedenis.
- De laatste 67 Dartbestanden uit `lib/` en `test/` zijn naar de kopie gesynchroniseerd en via hashes met de huidige bronbestanden vergeleken.

Deze aanpak liet de Flutter-tool starten en de doctor-diagnose afronden. De oorspronkelijke SDK en globale configuratie zijn niet aangepast. Er zijn geen packages gedownload, upgrades gedaan of projectbestanden verwijderd. Er is geen `sudo`, `chmod`, `chown` of `flutter clean` uitgevoerd. Eventuele dergelijke suggesties in ruwe toolmeldingen zijn uitvoer van Flutter, geen uitgevoerde handelingen of hersteladvies.

## Werkelijke uitkomsten

| Poging | Exit | Betekenis |
|---|---:|---|
| Gewoon `flutter doctor -v` | 1 | Stopt bij SDK-cachewrite, vóór diagnose. |
| Gewoon `flutter analyze` | 1 | Stopt bij SDK-cachewrite, vóór analyse. |
| Gewoon `flutter test` | 1 | Stopt bij SDK-cachewrite, vóór tests. |
| Directe Dart-versie | 0 | Alleen versie vastgesteld. |
| Flutter-toolsnapshot met tijdelijke SDK-cache: versie | 0 | Flutter 3.47.7/Dart 3.13.5 vastgesteld. |
| Eerste overlay-doctor en offline packagepoging, nog zonder geïsoleerde configuratie | 1 | Stuiten op schrijfbeperking rond globale toolconfiguratie. |
| Doctor met cache én configuratie geïsoleerd | 0 | Diagnose uitgevoerd, maar meldt **problemen in vier categorieën**. Exit 0 betekent hier niet een gezonde omgeving. |
| Offline `pub get` in de kopie | 69 | `flutter_lints` ontbreekt in de cache; dependencyoplossing mislukt. |
| Analyse met `--no-pub` op de laatste projectkopie | 1 | Analyse liep en meldt 473 issues, waaronder ontbrekende imports. Geen betrouwbare schone appanalyse en geen bewijs voor 473 zelfstandige appbugs. |
| Tests met `--no-pub` op de kopie | 1 | Stopt vóór tests: in de geïsoleerde kopie ontbreekt de gegenereerde `package_graph.json`, die offline dependencyherstel niet kon aanmaken. Dit bestand bestaat wel in het oorspronkelijke project. |
| Web-releasebouwpoging op de kopie | 1 | Dezelfde voorbereidingsblokkade; geen releasebuild en geen releaseruntime uitgevoerd. |

De packageconfiguratie verwijst naar 110 packages, waarvan 77 roots lokaal ontbreken. Doctor meldt onder andere problemen met beperkte systeem-/tooltoegang, Xcode-onderdelen, ADB/simulatorcommunicatie en DNS/netwerk. Daarom is niet verder gegaan met herhaalde builds of ontbrekende packages vervangen door andere versies.

De volledige Flutter-suite heeft deze fase **nul testgevallen uitgevoerd**. De aparte 36 beperkte Dart-model-/datacontroles zijn geen vervanging daarvoor.

## Wat nog nodig is

Gebruik een normale, complete ontwikkelomgeving met toegang tot de bestaande SDK-cache, de vereiste dependencies en zo nodig het netwerk. Controleer daar eerst de installatie met `flutter doctor -v`, herstel de dependencies met de bestaande versieafspraken en voer daarna analyse, tests en een echte releasecontrole uit. Dit document verklaart de huidige omgeving niet gereed en verandert geen dependencyversies.

Als daarvoor systeeminstallaties, upgrades, rechtenwijzigingen of ingrijpende SDK-ingrepen nodig blijken, moet eerst apart toestemming worden gevraagd. Deze fase heeft zulke ingrepen niet uitgevoerd.

Voor E06, E16 en E20 moeten jullie bovendien het doeltoestel/browser, besturingssysteem, netwerkcondities en de gewenste demonstratievorm afspreken. Een tijdelijke doctor-run is geen demonstratie van de app.

## Logprivacy

In het bewaarde doctorlog is één niet-relevant hardware-identificatienummer vervangen door `[apparaat-id weggelaten]`. De redactie is expliciet in het JSON-log geregistreerd; foutteksten, versies en resultaten zijn behouden. Overige inhoudelijke resultaten zijn niet weggefilterd.
