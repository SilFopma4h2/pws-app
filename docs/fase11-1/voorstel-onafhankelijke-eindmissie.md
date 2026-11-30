# Technisch voorstel — onafhankelijke eindmissie

Fase 11.1, 30 november 2026. **Voorstel ter beoordeling, niet geïmplementeerd.** Dit document verandert geen route, locatie, opslag of eindmissie. De fysieke volgorde en coördinaten kunnen bij een latere implementatie gelijk blijven.

## Probleem in de huidige structuur

`RouteModel.endLocationId` is nu het laatste fysieke punt. `missionLocationIds` laat dat punt altijd weg (`lib/models/route_model.dart:44–49`). In `ProgressState.statusOf()` wordt die fysieke plek behandeld als de eindmissie: eindmissievoltooiing bepaalt haar status (`progress_model.dart:56–62`). Het locatiedossier vervangt daar de gewone missie door `route.finalMission` (`location_screen.dart`, selectie van `mission`).

`finalMissionAvailable()` kijkt alleen of de gewone missies klaar zijn. `FinalMissionScreen` vereist daarnaast GPS-ontdekking van het laatste punt. Daardoor kunnen missieboek en eindmissiescherm verschillende betekenissen van “beschikbaar” tonen. De eindquiz kan met een gekozen route bovendien rechtstreeks via `/quiz/post` worden geopend. Deze afhankelijkheden moeten als samenhangend onderdeel worden gewijzigd; één getter aanpassen is niet voldoende.

**Compatibiliteitsval:** John Frostbrug heeft nu geen gewone missie in `route.missions`. Alle fysieke punten ineens als verplichte gewone missies tellen zou dus een niet-bestaande missie vereisen. De laatste locatie verwijderen zou juist bestaande functionaliteit en route-inhoud verliezen. Beide oplossingen zijn ongeschikt.

## Voorgestelde scheiding

Houd drie verschillende zaken uit elkaar:

1. **Fysieke route:** `locationIds` blijft alle fysieke stops in de bestaande volgorde bevatten.
2. **Gewone locatieopdrachten:** `missionLocationIds` beschrijft in die volgorde de locaties die werkelijk een gewone missie hebben.
3. **Digitale eindmissie:** `route.finalMission` blijft een afzonderlijk missieobject. Een expliciete, door jullie beoordeelde lijst `requiredMissionLocationIds` bepaalt welke gewone missies eerst afgerond moeten zijn.

De verplichte lijst mag alleen bestaande routeopdrachten bevatten. Een per ongeluk lege of ongeldige lijst moet een configuratiefout opleveren; geen stilzwijgende vrijgave. De concrete verplichte en optionele stops worden niet in deze fase gekozen.

Gebruik één centrale toegangsregel voor routeoverzicht, missieboek, eindmissiescherm en directe link. De regel controleert de afgesproken verplichte missies, **niet de GPS-status van de laatste fysieke stop**. Veiligheidsuitleg en een geschikte gebruiksplek blijven relevant; thuis afronden mag niet afhangen van een nieuwe locatiecheck.

## Gevolgen per onderdeel

| Onderdeel | Voorgestelde wijziging | Behoud en aandachtspunt |
|---|---|---|
| `RouteModel` | Fysieke volgorde, bestaande gewone missies en verplichte eindvoorwaarden expliciet onderscheiden. `endLocationId` mag het fysieke eindpunt blijven aanduiden. | Geen nieuwe coördinaten of herordening nodig. Het fysieke eindpunt betekent niet langer automatisch eindmissie. |
| Missievolgorde | Gewone missies blijven in routevolgorde. Een stop zonder gewone missie krijgt alleen bezoek-/dossierstatus. `currentLocationId` moet na zo'n bezoek verder kunnen. | Een bestaande laatste fysieke gewone missie mag niet verdwijnen of als eindmissie worden vervangen. |
| Eindmissiescherm | Toegang via dezelfde centrale verplichte-missieregel; geen eindpunt-GPS. | Laat zien welke verplichte missies ontbreken. Gebruik alleen kennis uit werkelijk behandelde onderdelen. |
| Locatiescherm | Verwijder de betekenis “laatste locatie = eindmissie”. Toon de echte gewone missie of het bestaande dossier. | John Frostbrug behouden als fysiek dossier; geen nieuwe gewone opdracht verzinnen. |
| Opgeslagen voortgang | Bewaar locatie-ID's, ontdekkingen, afgeronde missies, aanwijzingen, instellingen, quizresultaten en eerdere eindafronding met herkomst/schema- of inhoudsversie. | Geen automatische reset en geen terugwerkende claim dat oude afronding de nieuwe inhoud bewijst. |
| Aanwijzingen | Leg per eindvraag vast op welke behandelde kennis en aanwijzingen zij steunt. | De oude `clue_distance` niet stilzwijgend verwijderen of als nieuw gecontroleerd verklaren. Overgeslagen optionele inhoud mag geen noodzakelijke eindvoorwaarde zijn. |
| Missieboek | Fysieke bezoeken, gewone missieafronding en digitale eindmissie apart tonen. | “Beschikbaar” moet op ieder scherm dezelfde toegang betekenen. |
| Routeoverzicht | Tellingen voor bezoeken, gewone opdrachten en eindmissie afzonderlijk berekenen. | Huidige teller “gewone missies + eindmissie” met aantal fysieke locaties als noemer is niet meer passend. |
| Eindquiz | Centrale toegangsvoorwaarde na eindmissie toevoegen, ook voor directe links; passend terugpad bij overslaan. | Eerste eerdere antwoorden behouden. Een quizresultaat niet verwarren met routevoltooiing of bewezen leerwinst. |
| Ontwikkelmodus | Debughulpmiddelen aanpassen die `endLocationId` nu als eindmissie interpreteren. | Debuggrens behouden. De eindmissie openen mag geen onbezichte fysieke locatie als bezocht registreren. |
| Privacy | Alleen benodigde voortgang vastleggen. | Geen vrije persoonlijke reflectietekst toevoegen aan opslag om deze structuur te laten werken. |

## Bestaande opslag en eerdere appversies

Nu geeft `StorageService.loadProgress()` een lege stand terug wanneer `storageVersion` afwijkt (`storage_service.dart:18–19`). Alleen dat versienummer verhogen is dus geen behoudende migratie.

Voorgestelde aanpak voor een latere, afzonderlijke ontwikkelstap:

1. Gebruik nieuwe v2-opslagsleutels naast de bestaande v1-gegevens.
2. Lees bestaande v1-gegevens eenmalig in zonder ze te verwijderen of te overschrijven.
3. Valideer de oude route-ID en bewaar alle bekende voortgang. Rapporteer onbekende ID's of onleesbare data zonder de oorspronkelijke gegevens te vernietigen.
4. Registreer dat reeds bestaande eindmissieafronding bij de oude inhoud hoort. Kies samen of die als historische afronding wordt getoond of dat de nieuwe eindmissie apart opnieuw kan worden uitgevoerd. Dit besluit wordt niet door AI stilzwijgend genomen.
5. Beschrijf downgradegedrag: een oudere app kent v2 niet en ziet mogelijk alleen de oudere v1-stand. Laat dit niet voorkomen als actuele, gesynchroniseerde voortgang. De oude stand behouden is iets anders dan volledige tweerichtingscompatibiliteit.
6. Test mislukt opslaan vóór vrijgave. Maak pas een migratie gereed nadat de bestaande opslagfoutafhandeling is verbeterd.

Bewaar een testfixture met echte schema-v1-velden, geen verzonnen persoonsgegevens. Gebruik afzonderlijke testopslag; bestaande gebruikersgegevens niet als testdata muteren.

## Benodigde automatische tests — nog te bouwen/uitvoeren

| Testvoorstel | Verwacht gedrag | Eisen |
|---|---|---|
| F01 — verplichte missie ontbreekt | Eindmissie blijft dicht en noemt het ontbrekende onderdeel. | E06, E09, E17 |
| F02 — voorwaarden voldaan, eindpunt niet ontdekt | Digitale eindmissie opent zonder nieuwe GPS-check. | E06, E09, E12, E17 |
| F03 — laatste fysieke gewone missie | Blijft bestaan en bereikbaar, ook na digitale eindafronding. | E02, E04, E06, E10 |
| F04 — laatste dossier zonder gewone missie | Geen niet-bestaande missie verplicht; geen fictieve voltooiing van de locatie. | E06, E09, E16 |
| F05 — optionele/overgeslagen stop | Niet als bezocht of voltooid markeren; eindvragen vereisen haar niet-behandelde informatie niet. | E08–E12, E17 |
| F06 — alle ingangen en directe URL | Overzicht, boek en eindscherm gebruiken dezelfde toegangsregel. | E06, E09, E14, E16 |
| F07 — v1 naar v2 | Bestaande velden behouden; v1 origineel intact; oude en nieuwe inhoudsafronding onderscheiden. | E09, E15, E16 |
| F08 — opslagfout en onleesbare v2 | Geen stil dataverlies of vernietiging van v1; bruikbare foutmelding. | E09, E16, E20 |
| F09 — routewissel en terugkeer | Routes vermengen geen eindstatus of quizresultaten. | E09, E16, E19 |
| F10 — eindquiz direct openen | Geen voortijdige toegang of ongefundeerde leerclaim. | E03, E06, E08, E09, E17 |
| F11 — eindreflectie | Lege/vrije formulering kan proces afronden; geen tekstmatch, opgeslagen notitie of beheersingsclaim. | E03, E04, E08, E09, E15 |
| F12 — ongeldige voorwaarden | Lege/ongeldige configuratie wordt expliciet afgehandeld. | E06, E16, E20 |

Naast deze tests blijven handmatige navigatie, echte herstart, apparaat-/releasecontrole, didactische samenhang en praktische routecontrole nodig. Geen test in deze tabel is in fase 11.1 gebouwd of geslaagd verklaard.

## Waarschijnlijk betrokken bestanden bij latere implementatie

`lib/models/route_model.dart`, `progress_model.dart`, `lib/services/storage_service.dart`, `lib/providers/providers.dart`, `lib/data/routes.dart` uitsluitend voor expliciete voorwaarden, de routeoverzicht-, locatie-, missie-, missieboek-, eindmissie-, afsluiting-, quiz- en ontwikkelschermen, de router en gerichte tests.

De oude inhoud van MS02–MS07, fysieke locatievolgorde, navigatiegegevens en coördinaten hoeven bij deze technische scheiding niet automatisch mee te veranderen.

## Besluiten die jullie eerst moeten nemen

- Welke missies zijn verplicht, welke optioneel, en hoe wordt een ongeschikte fysieke stop onder begeleiding afgehandeld?
- Welke inhoud mag de eindmissie vragen bij iedere toegestane combinatie van werkelijk behandelde missies?
- Hoe tonen we oude eindafronding na inhoudsverandering zonder nieuwe beheersing te suggereren?
- Hoe moet teruggaan naar een oudere appversie worden uitgelegd?
- Hoe presenteren we bezoeken, opdrachtvoortgang, eindafronding en quizresultaten begrijpelijk naast elkaar?

Eigen besluit / onderbouwing / datum: ____________________________________

_______________________________________________________________________

Pas na jullie beoordeling volgt een afgebakende implementatiestap, met behoudende opslagmigratie en de bijbehorende tests. E17, E18 en E20 worden niet op grond van dit voorstel als behaald aangemerkt.
