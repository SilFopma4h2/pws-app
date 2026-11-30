# Fase 12 — afronding educatief prototype en producttoetsing

Datum: 30 november 2026. Uitvoerder: Claude Code (overgenomen van Codex).
Status: **conceptprototype**. Code en automatische tests zijn afgerond. Apparaattest, historische controle, praktische routecontrole en gebruikersbeoordeling zijn nog niet uitgevoerd.

Soorten bewijs in dit rapport:

| Soort | Betekenis |
|---|---|
| **CI** | Code-inspectie: iemand heeft de code gelezen. |
| **AT** | Automatische test: `flutter test`. |
| **BD** | Browserdemonstratie: een release-webbuild met de hand bediend in Chrome op een Mac. Dit is geen telefoon. |
| **AP** | Apparaattest op een echte telefoon. **Niet uitgevoerd.** |
| **HC** | Historische controle door leerlingen of docent. **Niet uitgevoerd.** |
| **GB** | Gebruikersbeoordeling door de doelgroep. **Niet uitgevoerd.** |

---

## 1. Werkelijk uitgevoerde wijzigingen

| Bestand | Wijziging |
|---|---|
| `lib/models/route_model.dart` | Veld `intro` toegevoegd. `requiredIdsForFinal` gebruikt standaard álle gewone en digitale missies, en niet meer het fysieke eindpunt. |
| `lib/models/progress_model.dart` | `missingForFinal()` en `doneMissionIds()` toegevoegd. Hiermee gebruiken alle schermen één regel. |
| `lib/data/routes.dart` | Per route gekoppeld: de introductie (A/B), MS05 als digitaal dossier en MS07 via `finalMissionBuilder`. `finalMission` (de oude eindmissie) blijft staan. |
| `lib/screens/final_mission/final_mission_screen.dart` | Toegang hangt af van de verplichte missies, niet meer van GPS bij de John Frostbrug. Ontbrekende missies worden bij naam genoemd. Toont MS07. |
| `lib/screens/final_mission/completion_screen.dart` | Samenvatting en kerninzichten komen uit MS07 en alle afgeronde missies, inclusief MS05. |
| `lib/screens/home/route_overview_screen.dart` | Introductiekaart, aparte kaart "Eindmissie beschikbaar", sectie "Digitaal dossier" en teller "X van N missies afgerond". Het label "Eindmissie" bij de brug is weg. |
| `lib/screens/location/location_screen.dart` | Het laatste fysieke punt is nu een gewoon dossier en niet meer de eindmissie. |
| `lib/screens/mission/mission_screen.dart` | Een digitale missie opent zonder GPS-poort. Na afronding verschijnt een knop naar de eindmissie als die beschikbaar is. |
| `lib/screens/mission_book/mission_book_screen.dart` | Telt missies via dezelfde regel als de rest (P2-fix, zie §11). |
| `lib/screens/developer/developer_screen.dart` | "Eindmissie openen" zet ook de onderwijsafronding. Knoppen hangen af van "heeft missie" in plaats van "is laatste punt". |
| `lib/screens/start/intro_screen.dart`, `info/info_screen.dart`, `route_selection/route_selection_screen.dart` | Tekst "bij de brug komt alles samen / waar de eindmissie wacht" aangepast aan de digitale eindmissie. |
| `test/final_mission_test.dart` | Herschreven voor MS07 op route A én B, plus een vergrendelingstest (zie §8). |
| `test/phase11_wiring_test.dart` | Twee tests toegevoegd: introductie, MS05 en MS07 per niveau, en de eindmissie gebruikt alleen behandelde missies. |
| `test/logic_test.dart` | Extra controle toegevoegd (zie §8, uitleg aanpassing). |
| `README.md` | Beschrijving eindmissie en verwijzingen bijgewerkt. |

Niet gewijzigd: coördinaten, routevolgorde, afbeeldingen, `lib/data/final_mission.dart` (de oorspronkelijke eindmissie, ongewijzigd in Git-commit `4822312`), quizzen, aanwijzingen en het opslagformaat. Er is niets gecommit.

## 2. Status MS01–MS07

| Missie | Route A | Route B | Vorm | Status |
|---|---|---|---|---|
| MS01 Hartenstein | gekoppeld | gekoppeld | fysiek | concept |
| MS02 Oude Kerk | gekoppeld | gekoppeld | fysiek | concept |
| MS03 Drielse Veer | — | gekoppeld | fysieke stop in de route; de opdracht zelf is "voorlopig digitaal" | concept |
| MS04 Dreyeroord | oude missie (Witte Huis) | gekoppeld | fysieke stop; opdracht "voorlopig digitaal" | concept, huidig gebruik locatie niet gecontroleerd |
| MS05 Oorlogsmonument | gekoppeld | gekoppeld | **digitaal dossier**, geen stop | concept |
| MS06 Begraafplaats | gekoppeld | gekoppeld | fysiek | concept |
| MS07 Eindmissie | gekoppeld (niveau A) | gekoppeld (niveau B) | digitaal | concept |

**Keuze MS05:** MS05 is als *aanvullende digitale activiteit* toegevoegd, via het al bestaande `digitalMissions` in het model.
- Waarom: het oorlogsmonument heeft geen gecontroleerde coördinaten en geen bekende veilige stopplaats. Een fysieke stop zou dus gegevens verzinnen.
- MS05 in een andere missie stoppen zou de bron (B003, dorp Renkum) mengen met een plek waar het verhaal niet over gaat.
- MS05 is **verplicht voor de eindmissie**, omdat burgerervaringen belangrijk zijn voor jullie hoofdvraag. Dat moeten jullie nog bevestigen (§15).
- Te vinden onder "Digitaal dossier" op het routeoverzicht. Er is geen GPS-controle.

## 3. Introductie

- Zichtbaar als kaart "Introductie" bovenaan het routeoverzicht. Die opent een uitklapvenster met de tekst van het eigen niveau (`phase11IntroA` / `phase11IntroB`). (BD: gezien in route A.)
- Behandelt: WO2 en Duitse bezetting, doel van de operatie, Market en Garden, resultaat (doorbraak lukte niet), gevolgen voor inwoners (Renkum, evacuatie) en hedendaagse herinnering.
- Leerdoelen die er *aangeboden* worden: L01, L02, L03, L05 (B uitgebreider dan A), L06 en L11. De introductie heeft zelf geen opdracht, dus niets wordt hier geoefend of getoetst.
- Het startscherm `IntroScreen` ("Jullie missie") is ongewijzigd en komt vóór de routekeuze. Daarom kan het nog geen niveau-eigen tekst tonen.

## 4. Werking van de eindmissie

1. De eindmissie gaat open wanneer **alle missies van de route** zijn afgerond: de gewone locatiemissies plus MS05. Eén regel (`finalMissionAvailable`) geldt voor het routeoverzicht, het missieboek, het eindscherm en de directe link `/final`.
2. **Er is geen GPS-controle bij de John Frostbrug nodig.** De brug blijft een fysiek dossier in de route.
3. MS07 wordt opgebouwd uit **alleen de missies die werkelijk zijn afgerond**. Er worden geen aanwijzingen of inzichten gevraagd van niet-behandelde locaties (AT).
   - Niveau A: chronologie (volgorde), koppelen van behandelde plaatsen en een reflectie.
   - Niveau B: informatie combineren (oorzaken van het mislukken en gevolgen), plaatsen verbinden, het perspectief van MS05 en een reflectie over vrede en vrijheid.
4. De knop "Aanwijzingen" en de centrale vraag bovenaan blijven bestaan, net als het voltooiingsscherm.
5. De eindquiz blijft pas bereikbaar na de eindmissie (bestaande router-regel).
6. Opslag: niet gewijzigd. Een oude eindafronding uit v1 blijft "legacy" en telt niet als nieuwe afronding (bestaand gedrag uit fase 11.1).

**Gevolgen voor het missieboek, de aanwijzingen en de quizzen:**
- *Aanwijzingen:* blijven per locatiemissie bestaan. MS05 en MS07 geven geen aanwijzing.
- *Missieboek:* telt nu ook MS05 mee als missie.
- *Quizzen:* ongewijzigd.
- *Centrale vraag:* blijft bovenaan staan. Niveau A van MS07 beantwoordt die vraag maar gedeeltelijk (zie §15).

## 5. Status van beide routes

| Route | Technisch beschikbaar | Fysiek gecontroleerd |
|---|---|---|
| A (basisschool): 7 stops + MS05 digitaal | ja | **nee** |
| B (middelbare school): 8 stops + MS05 digitaal | ja | **nee** |
| Nieuw routeontwerp uit het inhoudspakket (MS01–MS07-volgorde) | **niet aangemaakt** | nee |

Er is geen aparte conceptconfiguratie gemaakt. Daarvoor zijn coördinaten, afstanden en stopplaatsen nodig die nog niet zijn aangeleverd. Die gegevens verzinnen mag niet.

## 6. Leerdoelenmatrix L01–L12

Uitleg van de kolommen:
- *Aangeboden* = de informatie staat in de app.
- *Geoefend* = er is een opdracht over.
- *Getoetst* = het antwoord wordt automatisch nagekeken.

Reflecties worden nooit nagekeken. Afronding van een missie is geen bewijs van beheersing. "Oude missie" betekent een missie zonder leerdoellabel, waarvan de koppeling door jullie nog moet worden vastgesteld.

| | Aangeboden | Geoefend | Getoetst | Ontbreekt |
|---|---|---|---|---|
| L01 WO2 | Introductie A/B, Info-scherm | MS07-A volgorde | MS07-A volgorde; voor- en eindquiz (geen missie) | B: geen missietoets |
| L02 Doel | Introductie A/B | — | Quiz A en B, eerste vraag | Oefening in een missie |
| L03 Market/Garden | Introductie A/B | — | Quiz B ("Wat betekenen Market en Garden") | A: niet getoetst |
| L04 Chronologie | Introductie | MS02-A, MS07-A; B: oude missie brug (volgorde) | MS02-A, MS07-A (volgorde) | B: geen gelabelde opdracht |
| L05 Mislukken | Introductie (B uitgebreider) | MS07-B | MS07-B informatie combineren | A: alleen aangeboden |
| L06 Inwoners Renkum | Introductie, MS05 | MS05-A/B, MS07-B | MS05 meerkeuze | — |
| L07 Oorzaak/gevolg | MS02-B, MS03-B | MS02-B, MS03-B, MS07-B | meerkeuze MS02-B, MS03-B; MS07-B | A: ontbreekt |
| L08 Bron gebruiken | MS02-B, MS04-B, MS05-B | idem, MS07-B | meerkeuze in die missies | A: ontbreekt |
| L09 Perspectieven | MS05-B | MS05-B, MS07-B (reflectie) | **niet** (alleen reflectie) | A: ontbreekt; geen toetsing |
| L10 Locatie ↔ 1944 | MS01–MS04, dossiers | idem, MS07 | MS01-A, MS02, MS03-B, MS04-B | — |
| L11 Herdenken | Introductie, MS06, MS04-B | MS06 (reflectie), MS04-B | MS04-B (meerkeuze) | A: niet getoetst |
| L12 Oorlog, vrede, vrijheid | MS06-B | MS06-B, MS07-B (reflectie) | **niet** | A: ontbreekt; geen toetsing |

Bron van de koppelingen: `learningGoalIds` in de code (AT/CI). Didactische kwaliteit is niet beoordeeld (HC/GB open).

## 7. Beoordelingsmatrix E01–E20

Een eis staat alleen op *Behaald* bij voldoende bewijs. Dat geldt nu voor geen enkele eis volledig, omdat apparaattest, historische controle en gebruikersbeoordeling nog ontbreken.

| Eis | Status | Bewijs | Wat ontbreekt |
|---|---|---|---|
| E01 Historisch correct | Open | Bronnen gekoppeld (CI) | HC van alle beweringen (§11) |
| E02 Relevantie locaties | Gedeeltelijk | Dossiers en bronnen per stop (CI) | HC; MS04 huidig gebruik |
| E03 Leerdoel per missie | Gedeeltelijk | Fase-11-missies gelabeld (AT) | Oude missies (Mortierput, brug, Dreyeroord-A) hebben geen label |
| E04 Actieve verwerking | Gedeeltelijk | Elke missie heeft opdrachten (AT) | GB |
| E05 Doelgroep | Open | A/B-teksten verschillen (CI) | GB met 10–16-jarigen |
| E06 Schermen werken | Gedeeltelijk | 55 AT; BD release-web | AP op telefoon; testomgeving afspreken |
| E07 Ondersteuning | Gedeeltelijk | Hints en onbeperkte pogingen (AT/CI) | GB |
| E08 Feedback | Gedeeltelijk | Feedback per opdracht (CI) | HC en didactische beoordeling |
| E09 Voortgang | Gedeeltelijk | Eén toegangsregel, tellers (AT, BD) | AP |
| E10 Samenhang | Gedeeltelijk | Introductie, missies en MS07 sluiten op elkaar aan (CI) | HC/GB |
| E11 Haalbare route | Open | — | Praktische routecontrole |
| E12 Geen bediening tijdens fietsen | Gedeeltelijk | Veiligheidsscherm (BD), eindmissie digitaal, MS05 zonder stop (CI) | Praktijktest |
| E13 Respectvol | Gedeeltelijk | Rustige toon bij herdenkingsmissies (CI) | HC/GB |
| E14 Interface | Gedeeltelijk | BD | AP, GB |
| E15 Geen onnodige persoonsgegevens | Gedeeltelijk, sterk | Alleen voortgang, instellingen en quizantwoorden lokaal; reflectienotities niet opgeslagen; geen netwerkverzending (CI) | Bevestiging op een echt apparaat |
| E16 Stabiel | Gedeeltelijk | AT inclusief opslagfouten; BD herladen | AP |
| E17 Introductie en eindmissie | Gedeeltelijk | Beide gekoppeld (AT, BD) | Didactische beoordeling |
| E18 Onderbouwde ontwerpbesluiten | Gedeeltelijk | Rapporten fase 11–12 | Jullie eigen onderbouwing (§15) |
| E19 Routes verschillen | Gedeeltelijk | Andere stops, teksten, opdrachtsoorten en MS07-niveau (AT/CI) | GB |
| E20 Demonstreerbaar | Gedeeltelijk | Release-webbuild draait (BD) | Demo-omgeving afspreken; AP |

## 8. Werkelijk uitgevoerde tests

| ID | Wat | Resultaat |
|---|---|---|
| T12-01 | `flutter analyze` | 0 fouten, 0 waarschuwingen, 8 informatieve meldingen (stijl) |
| T12-02 | `flutter test` (alle bestanden) | **55 geslaagd, 0 mislukt** |
| T12-03 | `flutter build web --release` | Geslaagd (`build/web`) |
| T12-04 | BD: release-web in Chrome (Mac), lokaal via `python3 -m http.server` | Zie hieronder |

Wat in T12-04 met de hand is gecontroleerd:
- Opstarten.
- Veiligheidsscherm.
- "Jullie missie": tekst nu "Na de missies komt alles samen".
- Alleen/samen kiezen.
- Routekeuze A. Daar stond nog een foute zin over de eindmissie bij de brug; die is gevonden en aangepast.
- Voorkennisquiz overslaan.
- Routeoverzicht: "0 van 8 missies afgerond" en de introductiekaart. De introductie opent met de A-tekst.
- Sectie "Digitaal dossier" en MS05 openen zonder GPS. Daar stond het conceptkader dubbel; gevonden en opgelost.
- `/final` toont "vergrendeld" met de lijst ontbrekende missies, zonder de John Frostbrug.
- `/developer` in release stuurt door naar Instellingen. Er is geen ingang, en 7× tikken op het versienummer doet niets.
- Na herladen blijven de gekozen route en de veiligheidsbevestiging bewaard.

**Nieuwe of aangepaste automatische tests:**
- *Eindmissie vergrendeld zonder MS05:* noemt MS05 bij naam (test F01 uit het voorstel).
- *Eindmissie route A en B tot het voltooiingsscherm:* alle missies zijn afgerond, maar de **John Frostbrug is niet ontdekt**. Dekt F02 en de volledige MS07-doorloop met reflecties.
- *Bedrading:* introductie per niveau, MS05 verplicht, eindpunt niet verplicht, A krijgt MS07-A en B krijgt MS07-B.
- *Alleen behandelde inhoud:* MS07 bevat geen inzichten of perspectiefvragen van niet-afgeronde missies.

**Uitleg van de aanpassing aan `logic_test.dart` (uit fase 11.2):**
- De test "completing a mission unlocks the next location" bootste afronding na met alleen `completedMissionIds`.
- Codex had het model eerder zo veranderd dat fase-11-missies (zoals MS01 op Hartenstein) alleen meetellen via `educationCompletedMissionIds`. Dat moet voorkomen dat oude voortgang ten onrechte als nieuwe onderwijsafronding geldt.
- De echte app zet bij afronden altijd beide sets (`completeMission` in `providers.dart`). De test is dus aangepast aan wat de app werkelijk doet.
- Het bedoelde gedrag (missie af → volgende locatie beschikbaar) wordt nog steeds gecontroleerd.
- In fase 12 is een extra controle toegevoegd: met alleen oude voortgang blijft de volgende locatie **vergrendeld**. De test is daarmee strenger geworden, niet zwakker.

## 9. Geslaagd en mislukt

- Geslaagd: T12-01 t/m T12-04.
- Tijdens het werk mislukt en daarna opgelost: de oude eindmissietest, die uitging van de oude eindmissie bij de brug, is herschreven voor het nieuwe ontwerp.
- Mislukt en niet opgelost: geen.

## 10. Geblokkeerde of niet uitgevoerde controles

| Controle | Reden |
|---|---|
| Apparaattest iOS/Android | Geen toestel aangesloten. `flutter devices` meldt dat Developer Mode op het toestel uit staat. |
| GPS-controle met de hand | In de browser opent die een toestemmingsdialoog; bewust overgeslagen. Foutafhandeling is wel met AT getest (afstand, nauwkeurigheid, meldingen). |
| Alle opdrachtvormen met de hand | Alleen via AT (alle opdrachtsoorten, beide eindmissies) en BD van één missie. |
| Historische controle, praktische route en gebruikers | Werk voor de leerlingen en de docent (§15). |

## 11. Opgeloste essentiële en belangrijke problemen

| Prio | Probleem | Oplossing |
|---|---|---|
| P1 | Testomgeving kapot (505 analysemeldingen, tests draaiden niet) | Packages hersteld in fase 11.2 |
| P2 | Eindmissie vereiste GPS bij de laatste stop, terwijl het missieboek "beschikbaar" toonde | Eén toegangsregel, geen GPS-eis |
| P2 | Missieboek telde oude voortgang als afgeronde fase-11-missie | Telt via `isMissionDone` |
| P2 | Ontwikkelmodus "Eindmissie openen" liet de eindmissie dicht | Zet nu ook de onderwijsafronding |
| P2 | Routekeuze, startscherm en Info zeiden dat de eindmissie bij de brug wacht | Teksten aangepast |
| P3 | MS05 toonde het conceptkader twee keer (gevonden in BD) | Dubbele weergave verwijderd |

## 12. Resterende essentiële problemen

- **Geen bekende P1 in de code.**
- Er zijn wel twee risico's:
  1. Er is nog geen enkele test op een echt toestel. GPS, herstart van de app en leesbaarheid buiten zijn dus onbewezen.
  2. Tijdens deze fase draaide er nog een Codex-sessie op deze computer (`codex --ask-for-approval never`). Als die verder werkt, kan zij bestanden overschrijven. **Sluit die sessie** voordat je verdergaat.

## 13. Geaccepteerde kleine problemen (P3)

- 8 informatieve analysemeldingen: stijl, onder andere `print` in een testbestand en relatieve imports.
- Appversie `0.1.0` (in de app) en pakketversie `1.0.0+1` (`pubspec.yaml`) zijn niet gelijk.
- Wasm-waarschuwingen bij de webbuild. Niet van belang voor de demo.
- In de browserdemo leek de onderste "Digitaal dossier"-kaart deels achter de navigatiebalk te vallen. Het scherm heeft onderaan 32 px ruimte, dus dit is mogelijk alleen een momentopname tijdens het scrollen. Controleer het op de telefoon.
- Oude missies (Mortierput, Airborne at the Bridge, Dreyeroord op route A) hebben geen leerdoellabels. Dit is documentatie, geen fout in de werking.

## 14. Vergelijking met de nulversie

De nulversie is Git `4822312` plus `docs/audit-2026-11-30/nulversie.patch`.

| Onderdeel | Nulversie | Nu |
|---|---|---|
| Missies | Eigen missies per locatie | MS01–MS06 vervangen of aanvullen; Mortierput, brug en Dreyeroord-A ongewijzigd |
| Introductie | Alleen het algemene scherm "Jullie missie" | Plus een niveau-eigen historische introductie |
| Eindmissie | Bij de John Frostbrug, met GPS, één vaste missie | Digitaal (MS07), afhankelijk van de behandelde missies |
| Opdrachtsoorten | 8 | 9 (plus reflectie) |
| Opslag | v1, bij versieverschil leeg | v2 naast v1, behoudend (fase 11.1) |
| Ontwikkelmodus | Aan via config | Alleen in debug-build |
| Routes, coördinaten, foto's | — | **Ongewijzigd** |
| Tests | Logica + 2 schermdoorlopen | 55 tests, onder andere opslag, toegang en beide eindmissies |

## 15. Nog te doen door de leerlingen

1. **Codex-sessie sluiten.** Daarna de huidige stand vastleggen met een commit.
2. **Eindtestformulier invullen:** `eindtestformulier.md`, op een echte telefoon, beide routes.
3. **Historische teksten controleren:** zie `eindtestformulier.md`, deel C.
4. **Ontwerpbesluiten bevestigen:**
   - MS05 als digitaal en verplicht dossier: akkoord?
   - Moeten MS03 en MS04 op route B fysiek blijven, terwijl de opdracht "voorlopig digitaal" zegt?
   - Blijft de centrale vraag ("Waarom slaagde…") boven MS07-A staan, terwijl niveau A die vraag maar gedeeltelijk behandelt?
   - Moeten de oude missies (Mortierput, brug, Dreyeroord-A) leerdoellabels krijgen, of worden ze vervangen?
   - Vervangt een nieuw routeontwerp de huidige volgorde? Zo ja, lever dan gecontroleerde locatiegegevens aan.
5. **Demo-omgeving afspreken:** toestel, besturingssysteem, buildversie en begeleiding (voorwaarde voor E06, E16 en E20).

## 16. Technische uitleg op HAVO 5-niveau

De app is gebouwd met **Flutter**. Eén programma werkt daarmee op iPhone, Android en in de browser. De inhoud (teksten, vragen en antwoorden) staat los van de schermen, in `lib/data/`. Wie een tekst wil verbeteren, hoeft dus niets aan de schermen te veranderen.

Elke route is een lijst met locaties. Bij elke locatie hoort een dossier en meestal een missie. De app houdt bij welke missies af zijn en bewaart dat op de telefoon zelf. Er gaat niets naar internet.

Vroeger was "de eindmissie" gekoppeld aan de laatste locatie: je moest eerst met GPS bij de brug staan. Nu zegt één regel in het programma: *de eindmissie gaat open als alle missies af zijn.* Elk scherm vraagt diezelfde regel na, waardoor de schermen elkaar niet meer tegenspreken.

De eindmissie wordt bovendien elke keer opnieuw samengesteld uit de missies die je echt hebt gedaan. Zo vraagt ze nooit naar iets wat je niet hebt behandeld.

**Automatische tests** zijn kleine programma's die de app "nadoen". Ze klikken bijvoorbeeld een hele eindmissie door en controleren daarna of de voortgang is opgeslagen. Ze bewijzen dat de code doet wat bedoeld is. Ze bewijzen niet dat de geschiedenis klopt of dat leerlingen er iets van leren. Daarvoor zijn jullie eigen controles nodig.

## 17. Advies over de definitieve demonstratie

**Technisch is het prototype geschikt voor een demonstratie**, met de release-webbuild of een build op een telefoon. Doe eerst de volgende stappen:

1. Eén volledige test op het demotoestel (eindtestformulier, deel A en B).
2. De historische controle (deel C). Doe in de demo zolang geen uitspraken over "goedgekeurde" inhoud.
3. Gebruik in de demo de ontwikkelmodus van een **debug**-build om snel naar de eindmissie te gaan. Deel die build niet uit aan gebruikers.
4. Vertel eerlijk dat MS01–MS07 conceptinhoud zijn en dat de routes nog niet praktisch zijn gecontroleerd.
