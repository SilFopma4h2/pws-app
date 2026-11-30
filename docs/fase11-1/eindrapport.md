# Fase 11.1 — controle en afronding proefmissie Hartenstein

Datum: 30 november 2026. Status: controlefase afgerond voor zover uitvoerbaar; proefmissie blijft concept. De volledige Flutter-testuitvoering, releaseruntime, leerlingbeoordeling en praktische controle zijn niet afgerond. MS02–MS07 zijn niet geïmplementeerd en de fysieke routes zijn niet aangepast.

## 1. Werkelijk uitgevoerde werkzaamheden

1. Eerdere audit, fase-11-verslag, testlog, inhoudspakket en huidige code gelezen. Drie gespecialiseerde subagents hebben code/voortgang, didactiek/bronnen en testomgeving onderzocht. Hun belangrijkste bevindingen zijn centraal in code, bronpagina's en logs gecontroleerd.
2. Een extra momentopname gemaakt vóór de eerste wijziging: `nulmeting/werkstand-voor-controle.tar.gz` met manifest `nulmeting/bestanden-sha256.json`. Deze bewaart de broncode, bestaande tests, eerdere audit-/fase-11-documentatie en relevante rootbestanden. De oudere nulversie en alle eerdere bewijsbestanden blijven behouden.
3. De aangeleverde E01–E20 en L01–L12 **ongewijzigd** geregistreerd in `../projectkader/eisen-en-leerdoelen.md`.
4. De actuele MS01-leerdoelkoppeling gecorrigeerd van L01/L02/L03/L10 naar **L10**. De oorspronkelijke pakketlabels zijn niet uit de oude documenten verwijderd. A behandelt L10 expliciet maar beperkt; bij B blijft de verbinding met de concrete functie in 1944 gedeeltelijk.
5. Een onterechte latere presentatieclaim gecorrigeerd: het voltooiingsscherm toonde inzichten van afgeronde missies onder “Wat jullie hebben geleerd”. Nu staat er “Onderwerpen uit afgeronde missies”, met expliciete uitleg dat afronding geen aangetoonde beheersing is en een neutraal artikelicoon. Dit verandert geen route- of voortgangsstructuur.
6. De drie institutionele MS01-bronpagina's opnieuw geraadpleegd. De bron-/leerdoelbeoordeling en een afzonderlijk praktisch leerlingformulier gemaakt. Geen nieuwe historie of foto's aan de app toegevoegd.
7. De Flutter-/Dart-installatie, cache, gewone rechten, zichtbare lockinformatie en dependencies onderzocht. Een veilige tijdelijke SDK-/configuratieomgeving en projectkopie gebruikt, zonder originele SDK of globale instellingen te wijzigen.
8. De beperkte Dart-controles opnieuw uitgevoerd na de kleine codecorrecties; tests voor de actuele doelkoppeling en de neutrale voltooiingskop aangepast. Doctor-, analyse-, test- en releasebouwpogingen werkelijk uitgevoerd waar mogelijk en alle blokkades vastgelegd.
9. Een technisch voorstel voor de onafhankelijke eindmissie gemaakt. De grote structuurwijziging is **niet** uitgevoerd.

Er is niet gecommit of gestaged. De werkboom bevatte al gebruikerswijzigingen. Er zijn geen bestaande projectbestanden, tests, gebruikersgegevens of functionaliteiten verwijderd. Nieuwe documentatie bevat geen ingevulde leerlingoordelen of verzonnen resultaten.

## 2. Gewijzigde en nieuwe bestanden

### Bestaande bestanden gewijzigd in deze fase

| Bestand | Werkelijke wijziging | Waarom / eis |
|---|---|---|
| `lib/data/missions.dart` | Alleen MS01 A/B: actuele leerdoelkoppeling L10 en verklarende opmerkingen. | Onterechte L01–L03-dekking voorkomen; E03, E05, E18. |
| `lib/models/mission_model.dart` | Commentaar verwijst naar de nu beschikbare centrale definities en maakt duidelijk dat labels geen bewijs zijn. Geen datamodelwijziging. | E03, E18. |
| `lib/screens/final_mission/completion_screen.dart` | Neutrale kop, uitleg over procesafronding en artikelicoon in plaats van leerprestatiepresentatie. | E03, E08, E09, E17. |
| `test/phase11_hartenstein_smoke.dart` | Verwachte actuele leerdoelen aangepast naar L10. | E03; beperkte model-/datacontrole. |
| `test/phase11_hartenstein_test.dart` | Dezelfde doelkoppeling in de bestaande MS01-metadatatest aangepast. | E03, E06; Flutter-uitvoering open. |
| `test/final_mission_test.dart` | Asserties voor neutrale kop en expliciete uitleg; oude leerclaim mag niet verschijnen. | E03, E08, E09; uitvoering open. |
| `README.md` | Verwijzing naar centrale definities en dit actuele verslag. | E18, E20; oude verslagen blijven historisch bewijs. |

### Nieuw vastgelegd

- `docs/projectkader/eisen-en-leerdoelen.md` — letterlijke definities en bewijsafspraken.
- `docs/fase11-1/nulmeting/bestanden-sha256.json` en `werkstand-voor-controle.tar.gz` — extra nulmeting.
- `docs/fase11-1/bron-en-leerdoelcontrole-ms01.md` — inhoudelijke herbeoordeling en bronvindplaatsen.
- `docs/fase11-1/beoordelingsformulier-ms01.md` — eigen controles, code-uitleg en ontwerpbesluiten.
- `docs/fase11-1/voorstel-onafhankelijke-eindmissie.md` — uitsluitend technisch voorstel.
- `docs/fase11-1/omgeving/README.md`, `onderzoek.md` en `testomgeving.json` — omgevingsdiagnose, exacte uitvoer, beperkingen en veilige aanpak.
- `docs/fase11-1/testresultaten-ms01.json` — centrale bewijsregistratie en behoudscontrole.
- Dit eindrapport.

De fysieke routeconfiguratie, coördinaten, afbeeldingen, overige missies, quizinhoud, aanwijzingen, opslagstructuur en fysieke eindmissiekoppeling zijn in fase 11.1 behouden. De behoudscontrole vergelijkt met het manifest van de werkstand aan het begin van deze fase.

## 3. Werkelijk uitgevoerde tests en omgevingsonderzoek

### Eerder bewijs blijft afzonderlijk

`../fase11/testresultaten-ms01.json` bewaart de **36 beperkte Dart-controles uit fase 11**. Dat bewijs is niet overschreven. Die controles waren geen volledige Flutter-tests.

Na de kleine fase-11.1-wijzigingen is dezelfde beperkte test opnieuw uitgevoerd met de gecorrigeerde doelverwachting: de uitvoer meldt opnieuw **36 geslaagde model-/datacontroles**. Dit zijn geen 72 verschillende tests en geen bewijs voor schermen, GPS, opslag, appherstart of een release.

### Beperkte controles op de huidige code

| ID | Werkelijke opdracht / controle | Werkelijk resultaat | Grens |
|---|---|---|---|
| T111-01 | Directe Dart-uitvoering van `test/phase11_hartenstein_smoke.dart`. | Uitvoer: 36 beperkte model-/datacontroles geslaagd. | Alleen model en missiegegevens. |
| T111-02 | Directe Dart-analyse van `mission_model.dart`, `source_model.dart`, `historical_sources.dart`, `missions.dart` en de smoke-file. | `No issues found!`. | Alleen dit package-onafhankelijke deel; niet de gehele Flutter-app. |
| T111-03 | Directe formattering van de zes geraakte Dartbestanden. | 6 bestanden, 0 wijzigingen nodig; waarschuwing over ontbrekende `flutter_lints/flutter.yaml`. | Geen functionele test en geen volledige lintcontrole. |
| T111-04 | `git diff --check` en vergelijking met nulmeting. | Geen witruimtefout gemeld; behoud van eerdere bewijsbestanden en niet-bedoelde apponderdelen gecontroleerd. | Geen runtimebewijs. |

Deze vier opdrachten zijn in één shellaanroep uitgevoerd; de gezamenlijke exitcode was 0. De individuele exitcodes zijn in die aanroep niet apart vastgelegd. Het centrale testlog bewaart daarom de echte gecombineerde uitvoer en verzint geen afzonderlijke exitcodes.

### Exacte diagnosepogingen en blokkades

`omgeving/testomgeving.json` bevat twaalf commandresultaten met exacte argumenten, werkmappen, omgevingsvariabelen, uitvoer en individuele exitcodes. `omgeving/onderzoek.md` licht ze begrijpelijk toe.

| ID | Poging | Werkelijk resultaat |
|---|---|---|
| ENV01 | Gewoon `flutter doctor -v`. | Exit 1 vóór diagnose: SDK-cachewrite buiten sessieschrijfgrens. |
| ENV02 | Gewoon `flutter analyze`. | Exit 1 vóór analyse door dezelfde blokkade. |
| ENV03 | Gewoon `flutter test`. | Exit 1 vóór testuitvoering door dezelfde blokkade. |
| ENV04 | Direct `dart --version` en geïsoleerde Flutter-versieopvraag. | Versies werkelijk vastgesteld: Dart 3.13.5 en Flutter 3.47.7. Geen appwerking getest. |
| ENV05 | Flutter-toolsnapshot met tijdelijke cache, configuratie en projectkopie: doctor. | Exit 0 en diagnose afgerond, maar meldt **problemen in vier categorieën**. Geen gezonde omgeving. |
| ENV06 | `pub get --offline` in de kopie. | Exit 69: `flutter_lints` niet beschikbaar; dependencies niet opgelost. |
| ENV07 | Analyse met `--no-pub` na synchronisatie van de laatste code. | Analyse uitgevoerd, exit 1 met 473 meldingen inclusief ontbrekende imports en vervolgmeldingen. Geen bewijs voor 473 zelfstandige appfouten. |
| ENV08 | Tests met `--no-pub --reporter expanded` in de kopie. | Exit 1 vóór testgevallen: gegenereerde `package_graph.json` ontbreekt **in de kopie**. Het oorspronkelijke bestand bestaat en is behouden. |
| ENV09 | `build web --release --no-pub` in de kopie. | Exit 1 tijdens voorbereiding door dezelfde graphblokkade. Geen geslaagde releasebouw of releaseruntime. |

De exacte oorzaak van de oorspronkelijke blokkade is de schrijfgrens van deze sessie. De SDK-map heeft al de juiste gewone eigenaar en schrijfrechten. Er is geen vastgelopen lock aangetoond. Na tijdelijke cache-isolatie werd ook een schrijfgrens rond de globale toolconfiguratie zichtbaar; die is voor de diagnose naar `/private/tmp` omgeleid.

Een tweede blokkade is de onvolledige dependencyomgeving: 77 van 110 package-roots ontbreken. Doctor meldt daarnaast beperkte systeem-/tooltoegang, Xcode-/apparaatproblemen en falende DNS. In de kopie kon offline dependencyherstel de packagegraph niet genereren. Die fout mag niet als verwijderd origineel projectbestand of bewezen appregressie worden uitgelegd.

Er zijn geen package- of SDK-upgrades, downloads, rechtenwijzigingen, `sudo`, lockverwijdering of `flutter clean` uitgevoerd. De tijdelijke omleiding is geen permanent herstel. Voor ingrijpende vervolgingrepen moet eerst toestemming worden gevraagd.

### Geslaagd, mislukt en geblokkeerd uit elkaar

- **Beperkt geslaagd:** de 36 huidige model-/datacontroles; gerichte package-onafhankelijke analyse; formattering en witruimte-/behoudscontrole.
- **Uitgevoerd met problemen:** doctor in de tijdelijke omgeving rondde af maar rapporteerde vier probleemcategorieën. De volledige analyse liep in de kopie maar leverde geen geldige schone appbeoordeling op.
- **Mislukte voorbereidingspogingen:** offline dependencies oplossen en release bouwen. Dit zijn omgevings-/voorbereidingsresultaten, geen uitgevoerde falende gebruikersscenario's.
- **Geblokkeerd:** de volledige Flutter-testgevallen en echte releasecontrole. Nog steeds **nul Flutter-testgevallen uitgevoerd**; er zijn 37 voorziene gevallen. Er is geen geslaagde apparaat-, GPS-, opslag- of herstarttest bij gekomen.

## 4. Controle van Hartenstein A/B

| Onderwerp | Uitkomst van controle | Nog open |
|---|---|---|
| Historie | Drie institutionele bronpagina's ondersteunen het beperkte dossieronderwerp. | Kritische goedkeuring door beide leerlingen en controle van fotoherkomst; oude afstandsaanwijzing niet numeriek onderbouwd met de gelezen passages. |
| Leerdoelen | Actuele tags beperkt tot L10; A herkent de functie in 1944, B verwerkt plaats/context gedeeltelijk. | Leeftijdspassendheid, kwaliteit van uitleg en daadwerkelijke beheersing. |
| Bronnen | Specifieke pagina's, codes, vindplaats en conceptnotitie aanwezig. Links openen via bewuste actie. | Handmatig openen vanuit de echte app en beoordelen door leerlingen. |
| Begrijpelijkheid | Hint en voorbeelden aanwezig; woorden als hoofdkwartier, erfgoed en context vragen aandacht. | Doelgroepobservatie. |
| Antwoordverwerking A | Beperkte modelcontrole test alle opties en ongeldige keuzecollecties. | Geschreven schermflow uitvoeren. |
| Open reflectie B | Geen exact juist antwoord; model weigert automatische beoordeling; runner gebruikt neutraal pad. | Werkelijke lege/vrije-invoerschermtest en menselijke beoordeling van historische argumenten. |
| Feedback | B-voorbeeldargumenten benoemen zichtbaar verleden én context via bronnen. | Begrijpelijkheid en leergericht effect met leerlingen beoordelen; legacy-aanwijzing blijft aandachtspunt. |
| Voortgang/afronding | Voorbeelden openen registreert volgens de code nog geen voltooiing. Alleen expliciet afronden registreert een missie-ID en aanwijzing. Geen mastery- of reflectietekstveld in opslag. | Volledige Flutter-flow, opslagfalen, echte koude herstart. |
| Latere presentatie | Onterechte kop op het eindoverzicht geneutraliseerd en testasserties toegevoegd. | Werkelijke uitvoering van de bijgewerkte test; overige eindquizclaims blijven open. |
| Privacy | Nieuwe notitie blijft in schermgeheugen en wordt bij sluiten opgeruimd; niet aan opslag doorgegeven. | Netwerk-/apparaatcontrole van de gehele app en begrijpelijke privacyuitleg, inclusief externe kaarten/navigatie. |
| Navigatie | Missiescherm blokkeert zonder ontdekking; route/ID's behouden. | Centrale veiligheidsbevestiging, directe links en platformwerking. |
| Herstart | Bestaand model kan afgeronde locaties/aanwijzingen laden; geen automatische datamigratie of reset gedaan. | Echte appherstart; de bestaande mocktest is nog niet uitgevoerd en is geen toesteltest. |

De reflectie laat ook een leeg of niet-onderbouwd antwoord procesmatig afronden. Dat is geen historische goedkeuring van zo'n antwoord. Voorbeelden zijn hulpmiddelen, geen automatisch gemeten leerprestatie. De kleine schermkopcorrectie voorkomt die specifieke latere claim; zij lost niet alle bredere quiz- en leerwinstclaims op.

## 5. Ontwikkelmodus: codecontrole en releasetest

De broncode bevat vier samenhangende grenzen:

1. `AppConfig.developerToolsAllowed = kDebugMode`.
2. `unlockDevMode()` weigert buiten die grens.
3. `devModeProvider` vereist die grens, ook wanneer opgeslagen `devModeUnlocked` al waar is.
4. Instellingen negeren zeven tikken buiten debug; het ontwikkelscherm controleert de provider bij directe navigatie.

De bestaande twee controllertests bevatten opgeslagen ontgrendeling en een nieuwe ontgrendelpoging, maar zijn niet uitgevoerd. Een test die alleen in debug draait zou bovendien geen echte releasecontrole vervangen.

**Werkelijke releasestatus: open.** De web-releasebouwpoging is mislukt vóór de bouw. Er is dus geen reguliere release gestart, geen eerder opgeslagen ontgrendeling daarin geprobeerd en geen screenshotbewijs van afgeschermde toegang.

Handmatig testplan voor een complete omgeving (REL01, nog niet uitgevoerd): gebruik aparte testopslag met `devModeUnlocked: true`; start de echte release; controleer instellingen, zeven tikken en rechtstreekse `/developer`-navigatie; herstart en herhaal. Vergelijk met debug als controlevariant. Noteer platform, buildversie, gegevensbehoud en werkelijk gedrag. Wis of vervang geen persoonlijke voortgang om deze test te doen.

## 6. Vergelijking met E01–E20

De letterlijke definities staan in het centrale projectkader. **Geen producteis wordt in deze controlefase definitief als behaald gemarkeerd.** De tabel beschrijft huidig bewijs en de nog benodigde controle van het prototype als geheel.

| Eis | Aanwezig bewijs | Resterende beperking / controle | Status |
|---|---|---|---|
| E01 | MS01-bronpassages opnieuw gelezen; specifieke verwijzingen. | Leerlingverificatie en oude afstandsaanwijzing; overige historie buiten deze proef. | Gedeeltelijk bewijs, open. |
| E02 | Hartenstein heeft een inhoudelijk gemotiveerde functie als historische plaats/museum. | Alle fysieke locaties en onderscheidende functies beoordelen; geen praktijkbezoek. | Open. |
| E03 | Concrete proefdoelen; doelkoppeling aangescherpt; geen afronding-als-beheersing op aangepast onderdeel. | Leeftijdspassendheid en beheersing; B dekt L10 gedeeltelijk; overige missies. | Gedeeltelijk bewijs, open. |
| E04 | A laat herkennen, B laat redeneren; optionele vrije verwerking. | Uitvoering en inhoudelijke kwaliteit niet geobserveerd; andere fysieke missies niet beoordeeld. | Gedeeltelijk bewijs, open. |
| E05 | Niveaus en ondersteuning verschillen in code. | Taal, omvang en uitdaging met doelgroepen beoordelen. | Open. |
| E06 | Beperkte modelcontrole en inspectie; volledige tests voorbereid. | Geen volledige tests of afgesproken apparaat-/browseromgeving bewezen. | Geblokkeerd/open. |
| E07 | Hints, denkhulp en voorbeelden aanwezig. | Begrijpelijk en bruikbaar ondersteunen handmatig beoordelen. | Open. |
| E08 | Neutrale reflectiefeedback en bronverwijzingen; modelcontrole A. | Legacy-aanwijzing en eindquizclaims; begrip/historische juistheid van alle feedback. | Gedeeltelijk bewijs, open. |
| E09 | Expliciete procesafronding; neutralere voltooiingskop. | Opslagfouten, routewissel en te vroege eindmissiebeschikbaarheid; echte herstart. | Bekende problemen, open. |
| E10 | Nieuw MS01-verhaal is beschreven. | Aansluiting op oude aanwijzing en eindmissie; routebrede samenhang. | Bekende overgang, open. |
| E11 | Bestaande route behouden. | Geen fietsproef, geschikte stopplekken of tijds-/afstandsbewijs. | Niet praktisch gecontroleerd. |
| E12 | Stilstaan en goedgekeurde stop expliciet voorgeschreven. | Centrale veiligheidsbevestiging en werkelijke verkeers-/locatierisico's. | Open. |
| E13 | Reflectie zonder competitie of verplichte persoonlijke mening. | Respectvolle werking van alle locaties/opdrachten met leerlingen beoordelen. | Gedeeltelijk inspectiebewijs, open. |
| E14 | Eigen dossierstijl behouden; specifieke claim verduidelijkt. | Geen actuele screenshots of apparaat-/tekstgroottecontrole. | Open. |
| E15 | Geen opslag van nieuwe reflectienotitie in eigen code/model. | Gehele app, gedeeld toestel, netwerk en privacyuitleg controleren. | Gedeeltelijk inspectiebewijs, open. |
| E16 | Enkele beperkte controles geslaagd. | Volledige omgeving/testsuite, opslagfalen en platformstabiliteit niet aangetoond. | Geblokkeerd/open. |
| E17 | Afzonderlijk eindmissievoorstel en neutrale procesuitleg. | Introductie/eindmissie nog niet fase-11-conform; voorstel niet geïmplementeerd. | Open. |
| E18 | Audit, broncontrole, doelherbeoordeling en technische keuzes vastgelegd. | Leerlingenbeoordeling en praktijk-/didactisch bewijs voor belangrijke keuzes. | Gedeeltelijk bewijs, open. |
| E19 | A herkenning versus B open argumentatie. | Betekenisvol niveau- en routeverschil met doelgroepen toetsen. | Gedeeltelijk inspectiebewijs, open. |
| E20 | Code, documentatie en beperkte modelcontrole beschikbaar. | Geen actuele werkende release-/apparaatdemonstratie. | Nog niet aangetoond. |

## 7. Koppeling met L01–L12

De volledige beoordeling per doel staat in `bron-en-leerdoelcontrole-ms01.md`.

- L01, L02 en L03 waren pakketlabels, maar blijken niet voldoende behandeld/getoetst in de huidige proef. Ze zijn uit de actuele MS01-koppeling gehaald; de centrale definities en historische documenten zijn behouden.
- L10 is het relevante actuele doel. A controleert beperkte herkenning van de 1944-functie; B blijft gedeeltelijk en wordt niet automatisch inhoudelijk beoordeeld.
- L04–L09, L11 en L12 zijn met deze proef niet als afgedekt aangetoond. Bronlinks of algemene reflectie zijn onvoldoende bewijs voor bijvoorbeeld L08 of L12.
- Er is bij geen van de twaalf doelen beheersing door echte gebruikers vastgesteld. Geen leerlingtest of leerwinst verzonnen.

Een mogelijke latere verbetering voor B is een kort concreet dossierkaartje over de al aangeleverde 1944-functie en huidige functie, met expliciet twee argumenten. Dat is ter inhoudelijke beoordeling, niet in deze fase toegevoegd.

## 8. Geprioriteerde resterende technische en inhoudelijke problemen

| Prioriteit | Probleem / volgende afgebakende actie | Eisen | Soort benodigd bewijs |
|---|---|---|---|
| P0 vóór aantoonbare demo | Complete testomgeving met bestaande dependencies beschikbaar maken; huidige sandbox is tijdelijk omzeild voor diagnose maar niet volledig hersteld. | E06, E16, E20 | Doctorresultaat inhoudelijk beoordelen, volledige analyse/testsuite en actuele demo. |
| P1 vóór leerlingproef | Opslag wordt door controller niet afgewacht; schrijfproblemen niet zichtbaar. Gericht ontwerp en fout-/herstarttests maken. | E09, E16, E20 | Automatische opslagfouttests plus echte herstart. |
| P1 | Veiligheidsbevestiging niet centraal in router afgedwongen. Kleine centrale guard met tests ontwerpen. | E06, E12, E16 | Directe-link-/routertests en handmatige toegangstest. |
| P1 | Eindquiz doet positieve kennisclaims bij ontbrekende of gelijke/lagere voormeting. Neutrale, feitelijke terugkoppeling nodig. | E03, E08, E09, E17 | Tests voor ontbrekende/lagere/gelijke/hogere resultaten en didactisch oordeel. |
| P1 | Oude afstandsaanwijzing sluit niet aan op nieuwe MS01 en is hier niet numeriek onderbouwd. Geen nieuwe feiten verzinnen. | E01, E08, E10, E17 | Bron-/inhoudsbesluit en samenhangtest. |
| P1 | Historische en didactische verificatie door leerlingen ontbreekt; B-L10 is gedeeltelijk. | E01–E05, E08, E18, E19 | Beide formulieren, bronpassages en docent-/doelgroepfeedback. |
| P1 | Werkelijke releaseafscherming inclusief eerder opgeslagen ontgrendeling niet getest. | E06, E09, E16, E20 | REL01 op echte release en afzonderlijke testopslag. |
| P2 | GPS-foutpaden bestaan, maar toestemming, GPS uit, benaderde locatie en timeout zijn niet op platform gecontroleerd. | E06, E07, E11, E12, E16 | Gemockte platformtests plus handmatige GPS-controle. |
| P2 | Missieboek kan eindmissie beschikbaar noemen voordat de eindpunt-GPS-check is voldaan. | E09, E14, E17 | Centrale beschikbaarheidsregel in goedgekeurde eindmissiestap, daarna regressietests. |
| P2 | Routewissel met alleen quizgegevens kan zonder waarschuwing wissen. | E09, E16 | Controller-/dialoogtests en behoudsbesluit. |
| P2 | Overgang naar MS02–MS07, optionele stops en onafhankelijke eindmissie vragen expliciete keuzes en behoudende opslagmigratie. | E02, E04, E08–E12, E17–E20 | Eerst voorstel en praktijkgegevens beoordelen; later kleine implementatie-/migratietests. |

Een bestaand foutafhandelingspad in code is geen geslaagde platformtest. Een tijdelijk startende SDK is geen stabiele app. Een zichtbare conceptnotitie is geen historische goedkeuring.

## 9. Eigen controles en bijdrage van de leerlingen

Gebruik `beoordelingsformulier-ms01.md`, ieder afzonderlijk. Het bevat ruimte voor naam/datum, appversie, toestel, echte waarnemingen, eigen uitleg, ontwerpbesluiten en verbeterpunten. Alle resultaten staan bewust open.

De nieuwe reflectie werkt technisch als volgt: een gewone vraag vergelijkt een antwoord met het ingestelde antwoord; de reflectie omzeilt dat goed/fout-pad, toont voorbeelden en slaat pas na een expliciete afrondknop procesvoortgang op. De notitie wordt niet bewaard. Leg dit aan elkaar uit en laat zien waar die twee paden in de code uiteenlopen.

Jullie moeten nog zelf:

1. De bronpassages en bestaande fotoherkomst controleren en twijfels noteren.
2. A met alle opties en B met lege/eigen tekst uitvoeren in een geschikte testomgeving.
3. Begrijpelijkheid en leeftijdspassendheid beoordelen; B-L10 en het oude-aanwijzingsovergangspunt bespreken.
4. Echte herstart, ondersteuning, navigatie en later de releasecontrole uitvoeren en resultaten noteren.
5. De doeltoestellen/browser, netwerkcondities en demonstratievorm afspreken.
6. Het voorstel voor de onafhankelijke eindmissie beoordelen, inclusief verplichte/optionele missies en behandeling van oudere voortgang.

AI-bijdrage in deze fase: diagnose, code-/broninspectie, beperkte correcties, testaanpassingen en documentatie. Eigen leerlingoordelen, waarnemingen, historische goedkeuring of praktische controles zijn niet door AI ingevuld.

## 10. Advies over MS02–MS07 en vervolg

Implementeer MS02–MS07 nu nog niet. Rond eerst de twee leerlingbeoordelingen af en maak een volledige technische controle mogelijk. Pak vervolgens de hoge opslag-, veiligheids- en quizclaimpunten in kleine afzonderlijke wijzigingen aan, met relevante tests na iedere wijziging.

Beoordeel daarna `voorstel-onafhankelijke-eindmissie.md`. Dat voorstel behandelt RouteModel, fysieke volgorde, verplichte missies, opslagmigratie, aanwijzingen, missieboek, eindquiz, eerdere versies en automatische tests. Alleen het verhogen van `storageVersion` is ongeschikt, omdat de huidige loader dan lege voortgang teruggeeft. Een nieuwe opslagstructuur moet oude gegevens behouden en expliciet omgaan met vroegere inhoudsafronding.

Nieuwe fysieke locaties, volgorde of navigatiegegevens volgen uitsluitend na jullie toestemming en praktijkcontrole. De huidige vormgeving en routes zijn niet gewijzigd. De proef is beter onderbouwd en een specifieke leerprestatieclaim is verwijderd, maar het prototype is met de huidige open controles nog niet als volledig getest of demonstreerbaar afgerond verklaard.
