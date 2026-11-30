# Technische audit en nulmeting — 30 november 2026

## 1. Opdracht, werkwijze en nulversie

Deze eerste ontwikkelstap bestaat uit een technische audit, inventarisatie en voorstel. Er zijn drie subagents ingezet: functionaliteiten en architectuur; tests en producteisen; historische inhoud, route, didactiek en privacy. De hoofdonderzoeker heeft de belangrijkste bevindingen in de code nagekeken en samengevoegd.

**Er is geen appcode, historische inhoud, route, testcode of dependency aangepast.** De bevindingen hieronder komen uit code-inspectie, tenzij een uitgevoerde controle uitdrukkelijk wordt genoemd. Een code-inspectie is geen bewijs dat een functie op een telefoon goed werkt.

De aangetroffen werkstand:

- Git-referentie: `4822312a8bb5e61697bbd304abdf236be64eb9d4`.
- Er waren vooraf al **18 gewijzigde bestanden**, samen 211 toegevoegde en 62 verwijderde regels. Deze wijzigingen zijn bestaande werkzaamheden en zijn niet door deze audit aangebracht.
- Er stond ook een ongetrackte `.gitconfig`. Die is niet gewijzigd en niet opgenomen in de appnulversie.
- De bestaande wijzigingen aan de app en tests worden apart bewaard in `nulversie.patch`, naast dit document. De combinatie van de Git-referentie en deze patch beschrijft de onderzochte versie van de bijgehouden appbestanden. De patch is geen nieuwe implementatiestap.
- SHA-256 van die patch: `91208cba6c74d065f1a3bd63e65a1fc11b8359e3a8dd29f6f8698483cc235414`.
- Deze nulversie bevat geen SDK, packages, gegenereerde buildbestanden of persoonlijke Git-instellingen. Een werkende ontwikkelomgeving moet dus afzonderlijk worden hersteld.
- Appversie in `lib/config/app_config.dart:10`: `0.1.0`; pakketversie in `pubspec.yaml:19`: `1.0.0+1`. Deze twee versies zijn nog niet gelijkgetrokken.

De 18 bestaande wijzigingen staan in:

```text
lib/app/router.dart
lib/config/app_config.dart
lib/data/location_texts.dart
lib/data/missions.dart
lib/data/photo_credits.dart
lib/data/routes.dart
lib/models/mission_model.dart
lib/providers/providers.dart
lib/screens/developer/developer_screen.dart
lib/screens/final_mission/completion_screen.dart
lib/screens/location/location_screen.dart
lib/screens/map/map_screen.dart
lib/screens/route_selection/route_selection_screen.dart
lib/screens/settings/settings_screen.dart
lib/screens/start/start_screen.dart
lib/services/gps_service.dart
lib/widgets/missions/mission_runner.dart
test/logic_test.dart
```

Alle bestands- en regelnummers in deze audit verwijzen naar deze onderzochte werkstand. Ze kunnen na latere wijzigingen verschuiven.

## 2. Aanwezige functionaliteiten

| Onderdeel | Aanwezig in de code | Vindplaats |
|---|---|---|
| Appstructuur | Flutter, met aparte modellen, inhoud, schermen, services en herbruikbare onderdelen. Riverpod houdt de gedeelde voortgang bij; go_router bepaalt welk scherm opent. | `lib/main.dart:9`, `lib/providers/providers.dart:12`, `lib/app/router.dart:33` |
| Twee doelgroeproutes | Route A voor basisschool: 7 stops, waarvan 6 gewone missielocaties. Route B voor middelbare school: 8 stops, waarvan 7 gewone missielocaties. Beide eindigen bij de John Frostbrug. Er zijn 8 unieke locaties. | `lib/data/routes.dart:12`, `lib/data/locations.dart:37` |
| Starttraject | Startscherm, veiligheidsuitleg, introductie, alleen/samen kiezen en routekeuze. | `lib/app/router.dart:43`, `lib/screens/start/safety_screen.dart:29` |
| Routevoortgang | Locaties doorlopen de statussen vergrendeld, beschikbaar, ontdekt en voltooid. Het eindpunt komt beschikbaar na de gewone missies. | `lib/models/progress_model.dart:51` |
| GPS | Eenmalige meting na knopdruk, toestemmingsafhandeling, timeout, afstandscontrole en meldingen. Standaardstraal 40 meter, maximaal 30 meter nauwkeurigheidsbonus. | `lib/services/gps_service.dart:48`, `lib/config/app_config.dart:20` |
| Locatiedossiers | Preview, GPS-ontgrendeling, foto, route-eigen historische tekst en bronnen. | `lib/screens/location/location_screen.dart:47`, `lib/data/location_texts.dart` |
| Opdrachten | Meerkeuze, juist/onjuist, volgorde, koppelen, tekstinvoer, kaartvraag, beeldobservatie en informatie combineren. | `lib/models/mission_model.dart:1` |
| Ondersteuning | Hints, foutfeedback, uitleg na een goed antwoord en onbeperkte pogingen. Rustige feedbacktoon bij respectvolle missies. | `lib/widgets/missions/mission_runner.dart:13` |
| Missieboek en eindmissie | Verzamelde aanwijzingen, belangrijke kennis en route-eigen eindopdrachten. Het eindscherm controleert ook of het eindpunt met GPS is ontdekt. | `lib/providers/providers.dart:52`, `lib/screens/final_mission/final_mission_screen.dart:26` |
| Voor- en eindquiz | Antwoorden en invuldatum worden lokaal bewaard. De voortgangscontroller bewaart het eerste resultaat. | `lib/screens/quiz/quiz_screen.dart:32`, `lib/providers/providers.dart:81` |
| Kaart en navigatie | OpenStreetMap-kaarttegels, statusmarkers, rechte verbindingslijn, positie op verzoek en openen van Google Maps/Apple Kaarten. | `lib/screens/map/map_screen.dart:82`, `lib/services/navigation_service.dart:14` |
| Lokale opslag | Gekozen route, voortgang, quizresultaten en instellingen. Onleesbare voortgang valt terug op een lege beginstand. Wissen met bevestiging is aanwezig. | `lib/services/storage_service.dart:17`, `lib/models/progress_model.dart:118`, `lib/screens/settings/settings_screen.dart:23` |
| Testhulpmiddelen | GPS-simulatie, locaties ontgrendelen, voortgang wijzigen en resetten. De gesimuleerde GPS-positie wordt niet opgeslagen. | `lib/screens/developer/developer_screen.dart`, `lib/providers/providers.dart:123` |
| Toegankelijkheid | Minder-beweginginstelling, semantische feedbackmelding en pijlknoppen naast sleepbediening. | `lib/screens/settings/settings_screen.dart:107`, `lib/widgets/missions/mission_runner.dart:151`, `lib/widgets/missions/ordering_task.dart:80` |
| Bron- en fotoverantwoording | Bronnen per locatie; foto-overzicht met maker, licentienaam en bron-URL in de data. | `lib/models/source_model.dart:1`, `lib/data/photo_credits.dart:21` |

### De belangrijkste code in gewone taal

1. `lib/data/` bevat de inhoud en de gekozen antwoorden. Een technisch goed antwoord betekent dat het antwoord bij deze gegevens past. Het bewijst niet dat het antwoord historisch juist is.
2. `RouteModel.locationIds` bepaalt de volgorde. De laatste locatie is volgens het huidige ontwerp de eindmissielocatie. Een volgordewijziging kan dus ook het eindpunt veranderen.
3. `ProgressState` beschrijft wat is ontdekt en afgerond. `ProgressNotifier` verandert die voortgang en geeft een opdracht om haar op te slaan.
4. `GpsService` rekent uit of een gemeten positie binnen de ingestelde grens valt. De juiste grens en veilige stopplek moeten buiten worden gecontroleerd.
5. `MissionRunner` toont de opdrachten na elkaar en vraagt het model of een antwoord overeenkomt met het ingestelde antwoord.
6. `StorageService` vertaalt de voortgang naar tekstgegevens voor lokale opslag. Er is geen centrale onderzoeksdatabase in de onderzochte appcode aangetroffen.

De bestaande scheiding is bruikbaar voor kleine ontwikkelstappen. Een grote herbouw is op basis van deze audit niet nodig.

## 3. Technische tekortkomingen en ontbrekende onderdelen

Prioriteit **hoog** betekent: oplossen of bewust besluiten vóór gebruik in een leerlingproef. **Midden** betekent: nodig voor onderbouwing of betrouwbaarheid van het prototype. Dit zijn auditprioriteiten, geen verzonnen E-nummers.

| ID | Prioriteit | Bevinding en gevolg | Bewijs en beperking |
|---|---|---|---|
| A01 | Hoog | De normale Flutter-test- en analysecommando's werken in deze omgeving niet. Er is daardoor nog geen geslaagde testnulmeting. | SDK-cache is niet beschrijfbaar; 77 package-roots ontbreken. Zie testlog. Dit bewijst geen falende appfunctie. |
| A02 | Hoog | De router dwingt veiligheidsbevestiging niet centraal af. Een directe link kan volgens de code het normale starttraject omzeilen. | `lib/app/router.dart:23–40` controleert alleen een gekozen route; `safetyAccepted` wordt daar niet gecontroleerd. Nog niet interactief gereproduceerd. |
| A03 | Hoog | Developer Mode kan volgens de code ook in release via zeven tikken worden ontgrendeld. GPS- en voortgangssimulatie kunnen daarmee in een leerlingversie beschikbaar komen. | `app_config.dart:12–15`, `settings_screen.dart:50–57`, `providers.dart:117–120`, `developer_screen.dart:55–61`. Nog niet in een releasebuild getest. Jullie moeten de bedoelde grens tussen test- en leerlingversie kiezen. |
| A04 | Hoog | De eindquiz doet positieve uitspraken die niet uit de resultaten volgen. Zonder voormeting staat er dat de leerling nu veel verbanden kent; bij een gelijke of lagere score dat die vooraf al veel wist. | `lib/screens/quiz/quiz_screen.dart:177–196`. Code-inspectie. Neutrale, feitelijke terugkoppeling is nodig; leerwinst is niet aangetoond. |
| A05 | Hoog | Voortgang verandert op het scherm voordat bevestigd is dat opslag is gelukt. Opslagfouten worden niet zichtbaar afgehandeld. | `lib/providers/providers.dart:25–28`, `lib/services/storage_service.dart:31–34`. Dataverlies is een risico, geen gereproduceerd resultaat. |
| A06 | Hoog | De kaartlijn is een rechte verbinding tussen punten. Afstand en tijd zijn handmatig ingevulde teksten. Er is geen gecontroleerde fietsroute vastgelegd. | `lib/screens/map/map_screen.dart:82–86,119–126`, `lib/data/routes.dart:31–32,59–60`. Definitieve aanpassing wacht op praktijkgegevens. |
| A07 | Hoog | Historische inhoud is nog niet aantoonbaar gecontroleerd. | `README.md:335–337` noemt alle teksten voorbeeldteksten. `CONTROLEER` staat in locatieteksten, missies, quizzen en eindmissie. Ook ongemarkeerde feiten blijven te controleren. |
| A08 | Midden | Bronverwijzingen zijn niet precies genoeg om iedere bewering terug te vinden. Het model heeft alleen titel, organisatie en URL; locaties verwijzen vooral naar homepages. | `lib/models/source_model.dart:1–10`, `lib/data/locations.dart:13–34`. Geen eigen bronkoppeling per missie/quizvraag of geregistreerde controlestatus. |
| A09 | Midden | Leerdoelen en beoordelingscriteria zijn niet traceerbaar aan taken en quizvragen gekoppeld. De inhoud kent wel niveaus en belangrijke inzichten. | `lib/models/mission_model.dart:149–172`. Dit kan eerst met een eenvoudige leerdoelenmatrix worden onderbouwd; een uitgebreid nieuw systeem is niet vanzelf nodig. |
| A10 | Midden | Eindmissies noemen aanwijzingen en historische wegingen handmatig. Een route- of inhoudswijziging kan deze samenhang verbreken. Sommige bronkritiekopdrachten beschrijven een bron zonder exacte vindplaats. | `lib/data/final_mission.dart:233–291`, `lib/data/missions.dart:1371–1388`. Oorzakelijke weging en keuze voor echte of fictieve oefenbronnen zijn inhoudelijke keuzes voor jullie en de docent. |
| A11 | Midden | Privacyuitleg over lokale opslag, gedeelde toestellen en externe diensten ontbreekt als samenhangend onderdeel. | Opgeslagen velden: `progress_model.dart:118–130` en `quiz_model.dart:34–61`; kaartverzoeken: `map_screen.dart:114–117`; externe bestemmingen: `navigation_service.dart:14–50`. Geen netwerkverkeer gemeten en geen juridische beoordeling uitgevoerd. |
| A12 | Midden | Wisselen van route kan alleen ingevulde quizresultaten zonder waarschuwing wissen. De waarschuwing telt ontdekte locaties of voltooide missies, maar geen quizresultaten. | `lib/screens/route_selection/route_selection_screen.dart:36–64`, `lib/providers/providers.dart:33–43`. Afgeleid uit code; nog niet interactief gereproduceerd. |
| A13 | Midden | Een lopende missie wordt niet per opdracht opgeslagen. Bij verlaten of opnieuw starten begint deze opnieuw. | Opdrachtindex en hints staan in widgetgeheugen: `lib/widgets/missions/mission_runner.dart:32–36`. Jullie moeten bepalen of tussentijds hervatten een eis is. |
| A14 | Midden | Er is geen aangetroffen CI-configuratie of volledige apparaat-/route-integratietest. Twee widgettests gebruiken een erg hoog scherm van 390 × 2400. | `test/flow_test.dart:17`, `test/final_mission_test.dart:15`; geen `.github/workflows/` of `integration_test/`. Dit laat normale schermruimte en werkelijk platformgedrag open. |
| A15 | Laag | Foto-URL's zijn aanwezig in data, maar het infoscherm toont alleen onderwerp, maker en licentienaam. De koppeling tussen echte foto, maker en licentie is niet gecontroleerd. | `lib/data/photo_credits.dart:21–76`, `lib/screens/info/info_screen.dart:68–81`. Geen uitspraak over juridische juistheid. |
| A16 | Laag | README beschrijft een oude voorbeeldroute en tekstvelden in het verkeerde bestand. App- en pakketversie verschillen. | `README.md:102–144,219–222`, `lib/data/routes.dart:22`, `lib/data/location_texts.dart`, `lib/config/app_config.dart:10`, `pubspec.yaml:19`. |

### Historische, educatieve en praktische grenzen

- **Historisch:** controleer feiten, namen, aantallen, tijdstippen en causale uitspraken met precieze passages. Een homepage of een structureel geldige vraag is geen broncontrole.
- **Educatief:** hints, afwisseling en twee niveaus zijn aanwezig. Of leerlingen daardoor de bedoelde doelen bereiken, is niet beoordeeld. Een verschil tussen voor- en eindquiz bewijst op zichzelf nog niet dat de app de oorzaak van dat verschil is.
- **Praktisch:** geen route gefietst, stopplek bezocht of coördinaat ter plaatse gemeten. Veilige stilstandruimte, oversteken, toegang, wegdek, eventuele veerdienst, werkelijke afstand en duur blijven open.
- **Privacy:** de onderzochte eigen opslag bevat geen GPS-coördinaten of naamveld. Wel worden onder andere quizantwoorden, invuldatum en ontdekte locatie-ID's lokaal bewaard. Kaarttegels en externe navigatie zijn afzonderlijke gegevensstromen. Dit is code-inspectie, geen meting van al het netwerkverkeer.
- **Offline:** teksten en afbeeldingen zitten in de app; kaarttegels en externe links vragen netwerk. Offline bruikbaarheid en webherstart zijn niet handmatig aangetoond.

## 4. Vergelijking met E01–E20

**De oorspronkelijke definities van E01–E20 ontbreken in de onderzochte repository en in de aangeleverde prompt.** De ontvangen tekst begint bij onderdeel 14. Er is daarom geen geldige basis om onderwerpen zoals GPS, privacy of leerdoelen zelf aan bepaalde E-nummers toe te wijzen.

Onderstaande open status geldt voor iedere eis afzonderlijk. De eis is niet afgekeurd; de definitie en het acceptatiecriterium ontbreken.

| Eis | Definitie | Koppeling met code en tests | Beoordeling |
|---|---|---|---|
| E01 | Niet aangeleverd | Nog niet vast te stellen | Open — niet beoordeeld |
| E02 | Niet aangeleverd | Nog niet vast te stellen | Open — niet beoordeeld |
| E03 | Niet aangeleverd | Nog niet vast te stellen | Open — niet beoordeeld |
| E04 | Niet aangeleverd | Nog niet vast te stellen | Open — niet beoordeeld |
| E05 | Niet aangeleverd | Nog niet vast te stellen | Open — niet beoordeeld |
| E06 | Niet aangeleverd | Nog niet vast te stellen | Open — niet beoordeeld |
| E07 | Niet aangeleverd | Nog niet vast te stellen | Open — niet beoordeeld |
| E08 | Niet aangeleverd | Nog niet vast te stellen | Open — niet beoordeeld |
| E09 | Niet aangeleverd | Nog niet vast te stellen | Open — niet beoordeeld |
| E10 | Niet aangeleverd | Nog niet vast te stellen | Open — niet beoordeeld |
| E11 | Niet aangeleverd | Nog niet vast te stellen | Open — niet beoordeeld |
| E12 | Niet aangeleverd | Nog niet vast te stellen | Open — niet beoordeeld |
| E13 | Niet aangeleverd | Nog niet vast te stellen | Open — niet beoordeeld |
| E14 | Niet aangeleverd | Nog niet vast te stellen | Open — niet beoordeeld |
| E15 | Niet aangeleverd | Nog niet vast te stellen | Open — niet beoordeeld |
| E16 | Niet aangeleverd | Nog niet vast te stellen | Open — niet beoordeeld |
| E17 | Niet aangeleverd | Nog niet vast te stellen | Open — niet beoordeeld |
| E18 | Niet aangeleverd | Nog niet vast te stellen | Open — niet beoordeeld |
| E19 | Niet aangeleverd | Nog niet vast te stellen | Open — niet beoordeeld |
| E20 | Niet aangeleverd | Nog niet vast te stellen | Open — niet beoordeeld |

Vul na ontvangst per eis aan: letterlijke eis, meetbaar acceptatiecriterium, relevante bestanden, test-ID, testsoort, verwacht resultaat, werkelijk resultaat, bewijs, verantwoordelijke en resterende beperking. Een eis kan meerdere soorten bewijs nodig hebben. Een automatische test vervangt geen historische of praktische controle.

## 5. Uitgevoerde controles en werkelijke resultaten

### Automatische tests en technische controles

| Controle | Exitcode | Werkelijk resultaat | Status |
|---|---:|---|---|
| `flutter test --no-pub --reporter expanded` | 1 | Stopte vóór de testuitvoering: geen schrijftoegang voor `engine.stamp.tmp.*` en `engine.realm` in `/opt/homebrew/share/flutter/bin/cache/`. | Open — geen tests uitgevoerd |
| `flutter analyze --no-pub` | 1 | Stopte vóór analyse door dezelfde SDK-cacheblokkade. | Open |
| Direct Dart: Flutter-toolsnapshot met `test --no-pub --reporter expanded` | 1 | Flutter kon zijn SDK-cache-`lockfile` niet openen. Ook via deze route geen tests uitgevoerd. | Open |
| Direct Dart: `analyze --fatal-infos` | 3 | 462 meldingen, waaronder ontbrekende imports. Er ontbreken dependencies; vervolgmeldingen zijn daardoor niet betrouwbaar als losse appfouten te tellen. Geen schone analyse vastgesteld. | Open — omgeving onvolledig |
| Direct Dart: `format --output=none --set-exit-if-changed lib test` | 0 | 62 bestanden gecontroleerd; 0 formatteringswijzigingen nodig. Waarschuwing: `flutter_lints/flutter.yaml` niet leesbaar. `--output=none` heeft niets gewijzigd. | Formatteringscontrole geslaagd, met genoemde beperking |
| `git diff --check` | 0 | Geen witruimtefouten gemeld in de bestaande bijgehouden wijzigingen. | Geslaagd voor deze beperkte controle |
| Python-inspectie van package-configuratie | 0 | 110 package-verwijzingen; 77 verwijzen naar mappen die lokaal ontbreken, onder meer Riverpod, go_router, shared_preferences en flutter_lints. | Omgevingsprobleem vastgesteld |
| Direct Dart: `--version` | 0 | Dart 3.13.5 stable, macos_arm64. | Alleen versie vastgesteld |

Bij bovenstaande directe Dart-opdrachten is deze executable gebruikt:

```text
/opt/homebrew/share/flutter/bin/cache/dart-sdk/bin/dart
```

De volledige alternatieve testopdracht was:

```text
/opt/homebrew/share/flutter/bin/cache/dart-sdk/bin/dart /opt/homebrew/share/flutter/bin/cache/flutter_tools.snapshot test --no-pub --reporter expanded
```

Er zijn geen packages geïnstalleerd, dependencyversies veranderd, SDK-bestanden gerepareerd of rechten verruimd. De 462 analysemeldingen betekenen nadrukkelijk niet dat 462 zelfstandige fouten in de app zijn bewezen.

### Aanwezige testgevallen, nog niet uitgevoerd

Er zijn **30 gedeclareerde testgevallen** in drie bestanden. Hun aanwezigheid is door lezen en tellen vastgesteld; hun resultaat is open.

| Bestand | Aantal | Wat de bestaande testcode controleert |
|---|---:|---|
| `test/logic_test.dart` | 28 | GPS-tolerantie (8), routevoortgang (4), opslag (3), voortgangscontroller (2), antwoordcontrole (5), inhoudsstructuur (6). |
| `test/flow_test.dart` | 1 | Starttraject, route A, gesimuleerde GPS en Hartenstein-missie met fout antwoord, hint, aanwijzing en volgende locatie. |
| `test/final_mission_test.dart` | 1 | Route B-eindmissie vanuit vooraf ingevulde voortgang naar het voltooiingsscherm. |

Dit zijn geen twee volledige fietsroutes van start tot einde. De eindmissietest vult eerdere voortgang vooraf in. De tests gebruiken bovendien ingestelde antwoorden uit de appdata: daarmee wordt de technische verwerking gecontroleerd, niet de historische waarheid.

### Afzonderlijke beoordelingssoorten

| Soort | Werkelijke status | Wat nog nodig is |
|---|---|---|
| Automatische tests | Uitvoering geblokkeerd; 30 testgevallen blijven open. Formatterings- en witruimtecontrole zijn afzonderlijk geslaagd. | Werkende lokale SDK/dependencies; daarna bestaande en relevante nieuwe tests uitvoeren. |
| Handmatige technische tests | Niet uitgevoerd. | Telefoon/browser: echte GPS, toestemming weigeren, GPS uit, timeout, herstart, offline gedrag, kleine schermen, grote tekst, navigatie en toegankelijkheid. |
| Historische broncontrole | Niet uitgevoerd. | Leerlingen controleren concrete feiten en passages; docent of deskundige beoordeelt twijfelgevallen. |
| Didactische beoordeling | Niet uitgevoerd. | Leerdoelen, vraagkwaliteit, begrijpelijkheid en interpretatie van voor-/eindquiz met docent en doelgroep beoordelen. |
| Praktische routecontrole | Niet uitgevoerd. | Route fietsen en veilige stopplekken, coördinaten, toegang, duur en risico's vastleggen. |

### Gerichte testuitbreiding bij volgende wijzigingen

Voeg tests toe wanneer het bijbehorende onderdeel verandert; voer na iedere relevante wijziging eerst die gerichte tests uit. Doe daarna bij een afgeronde ontwikkelstap de bredere regressiecontrole. Een geblokkeerde test blijft open staan.

| Voorgestelde testgroep | Onderwerp | Eerst koppelen aan |
|---|---|---|
| T01 | Directe links zonder veiligheidsbevestiging/route, onbekende locatie, vergrendelde missie, eindpunt zonder GPS en `/complete` zonder afronding. | Werkelijke E-eisen over toegang en voortgang |
| T02 | Developer Mode in afgesproken leerling-/releaseversie, ook met opgeslagen ontgrendelstatus. | Werkelijke E-eisen en expliciet ontwerpbesluit |
| T03 | Eindquiz zonder voormeting, lagere/gelijke/hogere score; geen ongefundeerde positieve terugkoppeling. | Werkelijke E-eisen over educatie en rapportage |
| T04 | Mislukte opslag, opeenvolgende schrijfacties, herstart en routewissel met alleen quizresultaten. | Werkelijke E-eisen over voortgang en betrouwbaarheid |
| T05 | GPS-grenzen en platformfouten: geweigerd, definitief geweigerd, uitgeschakeld, timeout en onnauwkeurige locatie. | Werkelijke E-eisen over GPS |
| T06 | Alle bereikbare missies op beide routes, eindmissievoorwaarden en samenhang van aanwijzingen. | Werkelijke E-eisen over route/opdrachten |
| T07 | Kleine schermen/grote tekst, offline kaartfout, mislukte navigatie en ontbrekende afbeeldingen. | Werkelijke E-eisen over bruikbaarheid |
| T08 | Grenzen van antwoorddata: ook negatieve indexen; tekstnormalisatie met werkelijke accentinvoer. | Werkelijke E-eisen over opdrachtverwerking |

T01–T08 zijn voorgestelde testgroepen, geen reeds gebouwde of geslaagde tests. Het zijn ook geen vervangende producteisen. Koppel ze pas na ontvangst aan de echte E01–E20.

## 6. Bestanden die waarschijnlijk later wijzigen

| Kleine ontwikkelstap | Waarschijnlijke bestanden | Voorwaarde |
|---|---|---|
| Eisen en uitleg | `README.md`, dit auditdocument en een eenvoudige eisen-/testregistratie. | Oorspronkelijke E01–E20 ontvangen; bestaande documentatie actualiseren zonder appinhoud te verzinnen. |
| Bronnen beter controleerbaar maken | `lib/models/source_model.dart`, `lib/data/locations.dart`, `lib/widgets/common/sources_sheet.dart`; eventueel eerst alleen een bronnenregister in documentatie. | Kies de kleinste oplossing die specifieke vindplaatsen en controlestatus vastlegt; leerlingen leveren de bronnen. |
| Route- en eindmissiesamenhang | `lib/models/route_model.dart`, `lib/data/routes.dart`, `lib/data/final_mission.dart`, `lib/data/clues.dart`, `lib/screens/map/map_screen.dart`. | Structuur beoordelen mag; definitieve volgorde, stops, afstanden en inhoud wachten op praktijkgegevens en gecontroleerde historie. |
| Leerdoelen en opdrachten | Eerst leerdoelenmatrix; daarna zo nodig `lib/models/mission_model.dart`, `lib/data/missions.dart`, `lib/data/quizzes.dart`, `lib/data/location_texts.dart`. | Jullie en de docent kiezen leerdoelen, taakvormen en beoordelingscriteria. |
| Veiligheid en testmodus | `lib/app/router.dart`, `lib/config/app_config.dart`, `lib/providers/providers.dart`, `lib/screens/settings/settings_screen.dart`, zo nodig `lib/screens/developer/developer_screen.dart`. | Bedoeld leerling-/docentgedrag expliciet vastleggen; T01/T02 uitbreiden. |
| Privacy en fotoverwijzingen | `lib/screens/info/info_screen.dart`, `lib/widgets/common/sources_sheet.dart`, zo nodig een klein uitlegonderdeel. | Feitelijke uitleg over eigen opslag en externe diensten; fotoherkomst zelf controleren. |
| Opslag en routewissel | `lib/providers/providers.dart`, `lib/services/storage_service.dart`, `lib/screens/route_selection/route_selection_screen.dart`; hervatten alleen indien vereist ook `progress_model.dart` en `mission_runner.dart`. | Gedrag bij fouten en beoogd hervatten kiezen; T04 toevoegen. |
| Onderbouwde quizfeedback | `lib/screens/quiz/quiz_screen.dart`, gerichte widgettests. | Formuleer terugkoppeling die alleen zegt wat daadwerkelijk gemeten is. |
| Testuitbreiding | `test/logic_test.dart`, `test/flow_test.dart`, `test/final_mission_test.dart`; alleen waar nodig een klein gericht testbestand. | Werkende testomgeving en echte E-koppelingen. |
| Versie voorbereiden | `lib/config/app_config.dart`, `pubspec.yaml`, `README.md`. | Hertest en bekende beperkingen vastgelegd. `pubspec.lock` alleen aanpassen als de omgeving of een noodzakelijke packagewijziging dat vraagt; geen automatische upgrade. |

Deze tabel is een verwachting, geen toestemming om alle genoemde bestanden tegelijk te veranderen.

## 7. Geprioriteerd voorstel in afzonderlijke ontwikkelstappen

De onderstaande volgorde volgt de aangeleverde ontwikkelvolgorde. De hoge risico's uit de audit blijven zichtbaar totdat de betreffende stap is uitgevoerd. Voor een leerlingproef zijn een werkende testnulmeting en afhandeling van de hoge risico's nodig. Nog geen gereedverklaring geven.

| Stap | Afgebakend werk en oplevering | Controle en eigen bijdrage |
|---|---|---|
| 1. Nulversie en technische audit | Deze werkstand, patch, functionaliteiten en testblokkades vastleggen. | Uitgevoerd voor zover hierboven beschreven; geen geslaagde Flutter-nulmeting. Jullie kunnen één codepad van knop naar opslag aanwijzen. |
| 2. Problemen en ontbrekende onderdelen | E01–E20 letterlijk aanvullen en per eis acceptatiecriteria, auditbevindingen en bewijs koppelen. Testomgeving op de eigen ontwikkelmachine herstellen zonder onnodige upgrades. | Jullie leveren de oorspronkelijke eisen. Daarna de bestaande 30 tests en analyse uitvoeren; werkelijke uitslagen toevoegen. |
| 3. Historische gegevens en bronnen | Eerst één locatie als voorbeeld zorgvuldig documenteren; alleen benodigde bronstructuur verbeteren. | Jullie controleren één bewering met exacte passage en leggen uit waarom die bron passend is. Nog geen ongecontroleerde feiten vervangen. |
| 4. Route en eindmissiestructuur | Controleer de samenhang tussen stops, missies, aanwijzingen en eindpunt. Definitieve routegegevens pas verwerken na eigen onderzoek. | Jullie fietsen één traject en registreren veilige stopplek, coördinaten, tijd en risico's. Test de structurele samenhang opnieuw. |
| 5. Leerdoelen en opdrachtvormen | Koppel één missie aan een helder leerdoel, taak en quizvraag. Maak quizfeedback meetbaar en neutraal. | Jullie en docent kiezen doelen en vraagvormen. Test ontbrekende/gelijke/lagere/hogere voormeting; laat doelgroep de opdracht uitleggen. |
| 6. Veiligheid en privacy | Per kleine wijziging: veiligheidsroute afschermen; afgesproken Developer Mode-grens; begrijpelijke opslag-/privacyuitleg. | Jullie kiezen docent-/leerlinggedrag. Test directe links, releasegedrag en reset; controleer zelf welke gegevens lokaal/externe dienst betreffen. |
| 7. Voortgang en stabiliteit | Opslagfouten zichtbaar afhandelen, routewissel met quizdata behandelen, hervatten alleen indien nodig. | Jullie leggen uit wanneer iets op het scherm staat en wanneer het echt bewaard is. Gerichte opslag- en herstarttests uitvoeren. |
| 8. Tests uitvoeren en documenteren | Per eis alle nodige bewijssoorten verzamelen. Bestaande tests gericht uitbreiden en daarna regressietests uitvoeren. | Jullie voeren handmatige tests uit en bewaren werkelijke waarnemingen. Onuitvoerbare tests blijven open, met reden en volgende actie. |
| 9. Feedback verwerken | Kleine lijst bevindingen van docent/doelgroep/praktijkproef prioriteren; één onderwerp per wijziging. | Jullie beoordelen feedback en schrijven per punt op waarom het wel/niet wordt overgenomen. Voer passende tests na iedere relevante wijziging uit. |
| 10. Hertesten en nieuwe versie voorbereiden | Herhaal geraakte tests en bredere regressiecontrole; werk versie, uitleg en beperkingen bij. | Jullie beoordelen de uitkomsten en open punten. Geen eindversie of positieve resultaten claimen zonder bewijs. |

Als praktische routegegevens of gecontroleerde historie nog ontbreken, blijven de betreffende inhoudelijke onderdelen open. Onafhankelijke technische voorbereiding kan wel doorgaan. Er worden intussen geen vervangende locaties, routes of historische conclusies verzonnen.

## 8. Wat jullie moeten aanleveren, kiezen of controleren

1. **E01–E20:** de oorspronkelijke tekst en eventuele beoordelingscriteria. Zonder deze informatie is formele dekking niet vast te stellen.
2. **Historie:** precieze bronnen, passages/pagina's, gecontroleerde feiten, twijfels en naam van de controleur. Controleer ook de niet-gemarkeerde voorbeeldteksten en fotoherkomst.
3. **Praktijkroute:** gewenste stopvolgorde, veilige stopcoördinaten, bereikbare ingang/oversteek, afstand, werkelijke duur, toegang en waargenomen risico's. Lever voor Route A en B aan welke trajecten echt zijn onderzocht.
4. **Didactiek:** doelgroep/leeftijd, leerdoelen, eigen opdrachten en gewenste manier van beoordelen. Beslis of bronkritiek een echte historische bron gebruikt of een duidelijk herkenbare oefensituatie.
5. **Ontwerpkeuzes:** wel/geen docenttoegang tot Developer Mode in de leerlingversie; wel/geen hervatten midden in een missie; omgaan met routewissel en onderzoeksresultaten.
6. **Testuitvoering:** werkende lokale Flutter-omgeving en gekozen testtoestellen/browsers; zelf de handmatige controles uitvoeren en resultaten noteren.
7. **Feedback:** opmerkingen van docent en doelgroep inhoudelijk wegen; technische slagingspercentages vervangen deze beoordeling niet.

## 9. Registratie van deze ontwikkelstap

| Onderwerp | Werkelijke registratie |
|---|---|
| Nieuwe bestanden | `docs/audit-2026-11-30/audit.md`, `docs/audit-2026-11-30/nulversie.patch`. |
| Appwijziging | Geen. De 18 bestaande wijzigingen zijn behouden. |
| Inhoud van deze stap | Audit, inventarisatie, expliciet open eisenmatrix, testlog, prioriteiten, leerlingeninbreng en vastlegging van de onderzochte werkstand. |
| Waarom nodig | Voorkomen dat verder wordt gebouwd op ongecontroleerde inhoud, onbekende eisen of veronderstelde testresultaten. |
| Producteis | E01–E20 nog niet te koppelen: definities ontbreken. Deze stap volgt wel de ontvangen procesinstructies 14–18. |
| Tests en resultaten | Zie hoofdstuk 5. Geen runtime-test geslaagd verklaard; formatterings- en witruimtecontrole afzonderlijk geregistreerd. |
| Beperkingen | Geen werkende Flutter-testnulmeting, apparaatproef, broncontrole, didactisch oordeel of gefietste route. |
| Eigen controle/aanlevering | Zie hoofdstuk 8. |
| Kleine begripsopdracht | Kies Hartenstein. Teken hoe `available` via een GPS-controle `discovered` wordt en via de missie `completed`. Wijs aan welke bestanden rekenen, tonen en opslaan. Leg uit waarom dat niets bewijst over historische juistheid of een veilige stopplek. |

Gebruik bij iedere volgende kleine ontwikkelstap hetzelfde schema: gewijzigde bestanden; wat; waarom; letterlijke E-koppeling; uitgevoerde tests; werkelijke resultaten; resterende beperkingen; benodigde eigen bijdrage; korte code-uitleg en praktische begripsopdracht.
