# Fase 13 — definitieve technische eindrapportage

Missie Market Garden: educatief prototype voor een HAVO 5-profielwerkstuk Geschiedenis (Dorenweerd College). Geen commerciële app.
Datum: 30 november 2026. Technische uitvoering: Claude Code.

Soorten bewijs in dit rapport:

| Code | Soort bewijs | Uitgevoerd door |
|---|---|---|
| **GE** | Gerapporteerde gebruikerservaring | Leerlingen (mondeling gemeld, niet vastgelegd) |
| **AT** | Automatische test (`flutter test`) | AI, deze fase |
| **BO** | Brononderzoek: aangeleverde webpagina's gelezen | AI, deze fase |
| **AP** | Apparaattest met vastgelegde stappen | **Niet uitgevoerd** |
| **RC** | Praktische routecontrole met vastgelegde resultaten | **Niet vastgelegd** (zie §12) |
| **CI** | Code-inspectie | AI |

---

## 1. Samenvatting van het eindproduct

Een fietsroute-app in Flutter voor jongeren van ongeveer 10–16 jaar. Ze leren over Operatie Market Garden en de gevolgen ervan in de gemeente Renkum.

**Twee niveaus:**
- Route A (basisschool): 3 fysieke stops en 1 digitaal dossier.
- Route B (middelbare school): 4 fysieke stops en 2 digitale dossiers.

**Werkwijze in de app:**
- Bij een fysieke stop ontgrendel je met GPS een historisch dossier en doe je daarna een missie.
- Digitale dossiers en de eindmissie doe je op een rustige plek, zonder GPS.
- Er zijn geen punten, scores of timers. Reflecties worden niet beoordeeld en niet opgeslagen.

**Status:** de inhoud (MS01–MS07) is concept tot de historische controle door de leerlingen is afgerond (§7).

## 2. Vergelijking met de oorspronkelijke nulversie

De nulversie is Git `4822312` plus `docs/audit-2026-11-30/nulversie.patch`.

| Onderdeel | Nulversie | Eindproduct |
|---|---|---|
| Route A | 7 stops: Hartenstein, Mortierput, Dreyeroord, Begraafplaats, Oude Kerk, Airborne at the Bridge, John Frostbrug | 3 stops: Hartenstein, Oude Kerk, Begraafplaats, plus digitaal dossier Oorlogsmonument |
| Route B | 8 stops (als A, plus Drielse Veer) | 4 stops: Hartenstein, Oude Kerk, Memorial Dreyeroord, Begraafplaats, plus digitale dossiers Drielse Veer en Oorlogsmonument |
| Afstand en duur | ca. 12 km / 3,5 uur (A), ca. 15 km / 4,5 uur (B) | "Nog niet gemeten" (niet geschat) |
| Missies | Eigen missies zonder leerdoelen | MS01–MS06, elk met leerdoelen en bronnen |
| Introductie | Algemeen scherm "Jullie missie" | Plus een historische introductie per niveau |
| Eindmissie | Bij de John Frostbrug, met GPS, vaste vragen | Digitaal (MS07), opgebouwd uit de afgeronde missies |
| Opdrachtsoorten | 8 | 9 (plus reflectie zonder score) |
| Opslag | v1; bij een versieverschil leeg | v2 naast v1, behoudend |
| Ontwikkelmodus | Aan via config | Alleen in een debug-build |
| Quiz B | 8 vragen | 4 vragen (§7) |
| Tests | Logica plus 2 schermdoorlopen | 55 automatische tests |

## 3. Ontwikkeloverzicht

| Fase | Wie | Wat | Bewijs |
|---|---|---|---|
| Audit | Codex | Nulmeting en inventarisatie | `docs/audit-2026-11-30/` |
| 11 | Codex | Proefmissie MS01, reflectietaak | `docs/fase11/` |
| 11.1 | Codex | Hercontrole, leerdoelen, onderzoek testomgeving, voorstel eindmissie | `docs/fase11-1/` |
| 11.2 | Codex en Claude Code | Inhoud MS02–MS07 (Codex); testomgeving hersteld en koppeling (Claude Code) | `docs/fase11-2/` |
| 12 | Claude Code | Introductie, MS05 digitaal, onafhankelijke eindmissie MS07, testformulier | `docs/fase12/`, commit `98d15ba` |
| 12 (aanvulling) | Claude Code | Historische controlelijst, sjabloon voor de resultaten | commit `4807584` |
| 13 | Claude Code | Locatiekeuze, historische correcties, quiz B, eindrapport | dit rapport |

## 4. Definitieve functionaliteiten

- Startscherm, veiligheidsscherm, uitleg, alleen of samen, routekeuze A/B en een voorkennisquiz.
- Routeoverzicht met introductie, voortgang ("X van N missies afgerond"), fysieke stops en digitale dossiers.
- Kaart met de stops en navigatie via Google Maps of Apple Kaarten.
- GPS-controle per stop (straal 40 m), foutmeldingen, en een alternatieve opening als GPS niet lukt.
- Dossiers met tekst, foto, proefdoelen en bronnen.
- 9 opdrachtvormen, met hints, feedback en onbeperkte pogingen.
- Missieboek met aanwijzingen en kerninzichten.
- Digitale eindmissie per niveau, voltooiingsscherm en eindquiz.
- Lokale opslag (alleen op het toestel) en "voortgang opnieuw beginnen".
- Ontwikkelmodus, alleen in een debug-build.

## 5. Educatieve inhoud en leerdoelen

De introductie behandelt per niveau de Tweede Wereldoorlog, het doel van de operatie, Market en Garden, het resultaat, de gevolgen voor inwoners en de herinnering. De betekenis van Arnhem blijft in de introductie behouden.

**Missies per route:**

| Route | Missie (leerdoelen) |
|---|---|
| A | MS01 Hartenstein (L10) · MS02 Oude Kerk (L04, L10) · MS06 Begraafplaats (L11) · MS05 Oorlogsmonument (L06) · MS07-A (L04, L10) |
| B | MS01 (L10) · MS02 (L07, L08, L10) · MS04 Dreyeroord (L08, L10, L11) · MS06 (L11, L12) · MS03 Drielse Veer (L07, L10) · MS05 (L06, L08, L09) · MS07-B (L05–L12) |

**Leerdoelendekking.** Getoetst betekent dat het antwoord automatisch wordt nagekeken. Reflecties tellen niet als toets. Afronding van een missie is geen bewijs van beheersing.

| | Route A | Route B |
|---|---|---|
| L01 WO2 | Aangeboden; geoefend en getoetst in MS07-A (volgorde) | Aangeboden; **geen missietoets** |
| L02 Doel | Aangeboden; quizvraag | Aangeboden; quizvraag |
| L03 Market/Garden | Aangeboden; **niet getoetst** | Aangeboden; quizvraag |
| L04 Chronologie | MS02-A, MS07-A (getoetst) | **Geen gelabelde opdracht meer** (de oude brugmissie is weg) |
| L05 Mislukken | **Alleen aangeboden** | MS07-B (getoetst) |
| L06 Inwoners | MS05 (getoetst) | MS05 (getoetst), quizvraag |
| L07 Oorzaak/gevolg | **Ontbreekt** | MS02-B, MS03-B, MS07-B (getoetst) |
| L08 Bron | **Ontbreekt** | MS02-B, MS04-B, MS05-B (getoetst), quizvraag |
| L09 Perspectieven | **Ontbreekt** | MS05-B, MS07-B (alleen reflectie, **niet getoetst**) |
| L10 Locatie ↔ 1944 | MS01, MS02, MS07-A (getoetst) | MS01–MS04 (getoetst) |
| L11 Herdenken | MS06 (alleen reflectie) | MS04-B (getoetst), MS06 |
| L12 Vrede en vrijheid | **Ontbreekt** | MS06-B, MS07-B (alleen reflectie, **niet getoetst**) |

Het verschil tussen A en B is bewust. Wel valt bij route A de dekking van L07, L08, L09 en L12 weg. Dat is een open punt voor de didactische verantwoording.

## 6. Gekozen locaties en onderbouwing

De locatiekeuze is aangeleverd door de leerlingen, die de uitwerking aan ChatGPT hebben gedelegeerd.

**Onderbouwing:**
- De selectie sluit aan op de onderzoeksvraag over de gemeente Renkum.
- Mortierput, Airborne at the Bridge en John Frostbrug vallen buiten de verplichte routes. Hun inhoud blijft in de databestanden en in Git (commit `4807584`).

| Locatie | A | B | Vorm | Locatiegegevens |
|---|---|---|---|---|
| Hartenstein | ✔ | ✔ | fysiek | bestaande coördinaten in de app |
| Oude Kerk | ✔ | ✔ | fysiek | bestaande coördinaten |
| Memorial Dreyeroord | — | ✔ | fysiek | bestaande coördinaten; volgens de leerlingen praktisch gecontroleerd (niet vastgelegd) |
| Airborne Begraafplaats | ✔ | ✔ | fysiek | bestaande coördinaten |
| Drielse Veer (MS03) | — | ✔ | **digitaal** | geen gecontroleerde stopplaats |
| Oorlogsmonument (MS05) | ✔ | ✔ | **digitaal** | geen coördinaten |

- Er zijn geen nieuwe coördinaten, afstanden, reistijden of stopplaatsen toegevoegd.
- Afstand en duur tonen "nog niet gemeten".
- De volgorde van de stops volgt de aangeleverde lijst. Of die fietstechnisch handig is, is niet gecontroleerd.

## 7. Historische correcties en bronverwijzingen

De pagina's zijn door de AI gelezen op 30 november 2026 (BO). De leerlingen controleren de passages nog zelf. Uitgangspunt was `docs/fase12/historische-controle.md`.

| Nr | Was | Nu | Bron |
|---|---|---|---|
| H06 | "Ook in het dorp Renkum moesten gezinnen schuilen…" (introductie A/B, MS05-A) | Wordt nu gepresenteerd als de persoonlijke herinnering van één inwoner (schuilen in een kelder, daarna evacuatie). Expliciet: niet representatief voor alle inwoners. | B003 (oud-renkum.nl): auteur Gerard van der Schouw Jzn., persoonlijke ervaringen, kelder als schuilplaats, evacuatie 1 oktober 1944 |
| H06 | MS07-B: "Inwoners kregen … te maken met evacuatie, terugkeer en herstel" | "Persoonlijke herinneringen uit het dorp Renkum (B003) beschrijven schuilen en evacuatie" | B003. "Terugkeer en herstel" is niet in de bron gecontroleerd en daarom weggelaten |
| H10/H11/H22 | "Volgens het inhoudspakket … woonzorgfunctie; moet nog worden gecontroleerd" | "Het oorspronkelijke hotel is gesloopt. Op deze plek staat nu Het Gastenhuis, een woonzorgvoorziening voor mensen met dementie." | B073 (grunsvengroep.nl): hotel gesloopt vanwege slechte staat, nieuwbouw Het Gastenhuis. APP05 (hetgastenhuis.nl, **nieuwe bron**): gevestigd op de plek van het voormalige hotel Dreyeroord, sinds eind 2019 |
| H13 | "beschreef in 2001" | "publiceerde in maart 2001 zijn persoonlijke herinneringen" | B003: eerder gepubliceerd in *Echo's van zes dorpen*, maart 2001, pp. 14–27 |
| H30 | "Sinds 1977 heet hij de John Frostbrug" | "Sinds 1978" | Rijksmonumentenregister nr. 529907: "Op 17 december 1978 … vernoemd naar John Frost". Deze tekst wordt niet meer getoond, omdat de brug uit de routes is gehaald. |
| MS04 | Observatie: "Voorlopig digitaal" | Alleen vanaf de openbare weg; niet het zorgterrein op; geen foto's van bewoners of bezoekers | Besluit leerlingen (fysiek) + B073/APP05 (zorgvoorziening) |
| Quiz B | 8 vragen | Verwijderd: SS-divisies, landingsterreinen (had al een `CONTROLEER`-notitie), Sosabowski, Operatie Berlin. Die inhoud wordt na de routekeuze niet meer behandeld; het zijn gedetailleerde militaire details. | — (vragen bewaard in Git `4807584`) |

**Vereenvoudiging van militaire details:**
- De meest gedetailleerde militaire teksten (aantallen, eenheden, data bij de Mortierput, het Witte Huis, Airborne at the Bridge en de John Frostbrug) worden niet meer getoond, omdat die stops uit de routes zijn gehaald.
- Ze zijn niet verwijderd, maar ook niet gecontroleerd.

**Nog open: geen controle uitgevoerd, door AI of door de leerlingen:**
- H01–H05, H07–H09, H12, H14, H15: de nieuwe inhoud, nog zonder controle van de passages door de leerlingen.
- De quizvragen van route A (6) en route B (4), inclusief "Hongerwinter" in de burgervraag van B.
- H34: Info-scherm, "Na negen dagen strijd …".
- H35: alle foto's en hun licentievermeldingen, inclusief de vraag of de foto van Dreyeroord het oude hotel of het huidige gebouw toont.
- Er is in deze fase **geen controle door leerlingen geregistreerd**. De "eerste broncontrole door ChatGPT" is door de leerlingen aangeleverd als aandachtspunten. Die punten zijn hierboven met de bron zelf nagekeken.

## 8. Werkelijk uitgevoerde tests

**Fase 13 (nieuw):**

| ID | Wat | Resultaat |
|---|---|---|
| T13-01 | `flutter analyze` | 0 fouten, 0 waarschuwingen, 8 informatieve stijlmeldingen (dezelfde als fase 12) |
| T13-02 | `flutter test` | **55 geslaagd, 0 mislukt** |
| T13-03 | `flutter build web --release` | Geslaagd |
| T13-04 | `flutter build ios --release --no-codesign` | Geslaagd: `Runner.app` (21,5 MB), **niet ondertekend en niet geïnstalleerd** |
| T13-05 | `flutter devices` | Er is een iPhone (iOS 27.2) draadloos verbonden. Er is niets op geïnstalleerd. |

**Aangepaste tests:**
- Deze tests gingen uit van de oude routes, met de John Frostbrug als laatste stop zonder missie.
- Ze controleren nu:
  - de nieuwe stoplijsten;
  - dat elke fysieke stop een missie heeft;
  - dat de Drielse Veer digitaal is;
  - dat verwijderde stops niet meer in de route zitten, terwijl hun oorspronkelijke inhoud bewaard blijft;
  - dat de eindmissie opent zonder GPS-ontdekking van de laatste stop.
- Het bedoelde gedrag blijft dus getest. Geen enkele test is weggelaten.

**Eerdere tests (fase 12, apart):**
- 55 geslaagde automatische tests op de toenmalige routes.
- Browserdemonstratie van de release-webbuild op een Mac.
- Debug-APK voor Android, gebouwd vóór de wijzigingen van fase 13 en dus **verouderd**.

**Gebruikerservaring (GE):**
- De leerlingen melden dat de app op een iPhone werkt, geïnstalleerd via Xcode.
- Toestelmodel, build en de afzonderlijke controles zijn niet geregistreerd.
- Deze melding gaat over een versie van vóór fase 13. Ze bewijst niet dat GPS, de routes of de afzonderlijke eisen getest zijn.

## 9. Beoordeling E01–E20

Een eis staat alleen op *Behaald* als het bewijs volledig is. Dat is bij geen enkele eis het geval.

| Eis | Status | Bewijs | Ontbreekt |
|---|---|---|---|
| E01 Historisch correct | Gedeeltelijk | Correcties met bron (BO, §7) | Controle door de leerlingen van de overige beweringen, quizzen en foto's |
| E02 Relevantie locaties | Gedeeltelijk | Selectie op de Renkum-onderzoeksvraag; dossiers met bron | Controle door de leerlingen |
| E03 Leerdoel per missie | Gedeeltelijk, sterk | Alle routemissies hebben leerdoelen (AT/CI) | Didactische beoordeling |
| E04 Actieve verwerking | Gedeeltelijk | Elke missie heeft opdrachten (AT) | Gebruikersbeoordeling |
| E05 Doelgroep | Open | Teksten A/B verschillen (CI) | Test met de doelgroep |
| E06 Schermen werken | Gedeeltelijk | 55 AT; builds geslaagd; GE iPhone | Vastgelegde apparaattest |
| E07 Ondersteuning | Gedeeltelijk | Hints en pogingen (AT/CI) | Gebruikersbeoordeling |
| E08 Feedback | Gedeeltelijk | Feedback per opdracht (CI) | Historische en didactische controle |
| E09 Voortgang | Gedeeltelijk | Eén toegangsregel, tellers (AT) | Apparaattest |
| E10 Samenhang | Gedeeltelijk | Renkum-focus, introductie, MS05 verplicht, MS07 (CI) | Didactische beoordeling |
| E11 Haalbare route | **Open** | Dreyeroord volgens de leerlingen gecontroleerd | Gemeten afstand en duur; vastgelegde routecontrole |
| E12 Geen bediening tijdens fietsen | Gedeeltelijk | Veiligheidsscherm; eindmissie en 2 dossiers digitaal; observatie-instructies (CI) | Praktijktest |
| E13 Respectvol | Gedeeltelijk | Rustige toon; geen foto's van bewoners bij de zorglocatie (CI) | Beoordeling |
| E14 Interface | Gedeeltelijk | Gebruik ongewijzigd; GE iPhone | Gebruikersbeoordeling |
| E15 Geen onnodige persoonsgegevens | Gedeeltelijk, sterk | Alleen voortgang, instellingen en quizantwoorden op het toestel; notities niet opgeslagen; geen netwerkverzending (CI, AT) | Bevestiging op het toestel |
| E16 Stabiel | Gedeeltelijk | AT inclusief opslagfouten | Apparaattest |
| E17 Introductie en eindmissie | Gedeeltelijk | Beide gekoppeld en per niveau (AT) | Didactische beoordeling |
| E18 Onderbouwde besluiten | Gedeeltelijk | Rapporten fase 11–13; locatiekeuze onderbouwd op de onderzoeksvraag | Eigen onderbouwing van de leerlingen in het PWS |
| E19 Routes verschillen | Gedeeltelijk, sterk | Andere stops, dossiers, teksten, opdrachten en eindmissie (AT/CI) | Gebruikersbeoordeling |
| E20 Demonstreerbaar | Gedeeltelijk, sterk | iOS-build en webbuild geslaagd; GE iPhone | Generale repetitie op het demotoestel |

## 10. Bekende kleine bugs (P3, geaccepteerd)

- 8 informatieve stijlmeldingen van `flutter analyze`.
- Appversie `0.1.0` en pakketversie `1.0.0+1` zijn niet gelijk.
- Wasm-waarschuwingen bij de webbuild.
- Mogelijk valt de onderste kaart "Digitaal dossier" deels achter de navigatiebalk (fase 12, niet bevestigd).
- Het startscherm toont nog het label "ARNHEM · OOSTERBEEK · DRIEL · 1944". Dat is ongewijzigd gelaten als onderdeel van de vormgeving; de introductie behandelt Arnhem nog wel.
- In `logic_test.dart` is bij het bijwerken ook de opmaak van een paar ongewijzigde tests aangepast. Hun inhoud is niet veranderd.

## 11. Resterende beperkingen

- Afstand, duur en fietsvolgorde zijn niet gemeten of gecontroleerd.
- De historische controle door de leerlingen is niet uitgevoerd of niet aangeleverd (§7).
- Er is geen vastgelegde apparaattest. De GPS-controle buiten is door de AI niet getest.
- Bij route A wordt de dekking van L07–L09 en L12 niet getoetst of ontbreekt (§5).
- De oude eindmissie, de oude missies en de oude teksten van verwijderde stops staan nog in de code. Ze worden niet getoond en zijn niet gecontroleerd.
- Een webversie in Safari op de iPhone werkt alleen via **https**, anders weigert Safari GPS. Lokaal (`http://`) werkt GPS dus niet op de iPhone.

## 12. Gedocumenteerde eigen bijdragen van de leerlingen

Hieronder staat alleen wat in dit project of in de opdrachten is vastgelegd:
- Onderzoeksvraag, doelgroep, eisen E01–E20 en leerdoelen L01–L12 (`docs/projectkader/`).
- Het inhoudspakket van fase 11, met bronnen B001–B073 en de ontwerpen van MS01–MS07.
- De opdrachten (prompts) voor alle fasen, inclusief deze.
- De besluiten:
  - Dreyeroord wordt een fysieke stop (met de melding dat de plek praktisch is gecontroleerd);
  - de eindmissie is los van een locatie;
  - MS05 is digitaal en verplicht;
  - de locatiekeuze van fase 13 (uitwerking gedelegeerd aan ChatGPT).
- Een gebruikstest van de app op een iPhone via Xcode (alleen mondeling gemeld).

**Niet aangetroffen in het project:**
- het ingevulde eindtestformulier;
- de historische controlelijst;
- het logboek, de uren en de individuele bijdragen.

Die moeten de leerlingen zelf in het PWS opnemen.

## 13. Bijdrage van AI

| AI | Bijdrage |
|---|---|
| OpenAI Codex | Audit, nulmetingen, fase 11–11.1, de inhoudscode voor MS02–MS07 en de opslag- en veiligheidswijzigingen |
| Claude Code | Testomgeving, koppeling van de inhoud, introductie, eindmissie MS07, MS05 digitaal, routes van fase 13, historische correcties met bronnen, tests, builds en rapporten |
| ChatGPT (door de leerlingen gebruikt) | Uitwerking van de locatiekeuze en een eerste historische broncontrole |

De AI heeft geen historische feiten toegevoegd zonder aangeleverde of gelezen bron. Waar een bron ontbrak, is de bewering weggelaten of als open gemarkeerd.

## 14. Technische uitleg op HAVO 5-niveau

De app is gemaakt met **Flutter**. Dat is een programmeeromgeving waarmee één programma werkt op iPhone, Android en in de browser.

**Hoe de code is opgebouwd:**
- De inhoud staat los van de schermen. Teksten, vragen, antwoorden en bronnen staan in `lib/data/`.
- Een route is een lijst met stops (`locationIds`). Bij elke stop horen een dossier en een missie.
- Digitale dossiers staan in een aparte lijst (`digitalMissions`). Daarvoor is geen GPS nodig.

**Hoe de app werkt:**
- Bij een stop meet de telefoon de afstand tot de coördinaten van de locatie. Binnen ongeveer 40 meter gaat het dossier open.
- De app bewaart welke missies af zijn, op de telefoon zelf. Er gaat niets naar internet.
- De eindmissie gaat open als alle missies van de route af zijn, ook de digitale.
- De eindmissie wordt opgebouwd uit wat je echt hebt gedaan. Zo vraagt ze nooit naar een plek die je niet hebt behandeld.

**Automatische tests** zijn kleine programma's die de app nabootsen. Ze klikken bijvoorbeeld een hele eindmissie door en controleren of de voortgang is opgeslagen. Ze bewijzen dat de code werkt zoals bedoeld. Ze bewijzen niet dat de geschiedenis klopt of dat leerlingen er iets van leren.

## 15. Demonstratie-instructies

**Native iOS (aanbevolen, zo is het ook door de leerlingen gebruikt):**
1. Verbind de iPhone met de Mac (kabel of hetzelfde wifi-netwerk) en zet op de iPhone Developer Mode aan.
2. Open `ios/Runner.xcworkspace` in Xcode. Kies bij *Signing & Capabilities* jullie eigen team.
3. Draai in de projectmap: `flutter run --release -d <naam-van-de-iPhone>`. Of kies in Xcode het toestel en druk op Run.
4. Vertrouw de ontwikkelaar op de iPhone als daarom wordt gevraagd: Instellingen → Algemeen → VPN en apparaatbeheer.

**Snel naar de eindmissie:**
- Een **release**-build heeft geen ontwikkelmodus.
- Wil je in de demo snel naar de eindmissie, gebruik dan `flutter run` (een debug-build) en kies Instellingen → Developer Mode → "Eindmissie openen".
- Deel een debug-build niet uit aan gebruikers.

**Webversie (alleen als reserve):**
- Bouwen: `flutter build web --release`.
- Openen op de Mac: `cd build/web && python3 -m http.server 8080`, daarna `http://localhost:8080`.
- GPS werkt in de browser alleen via https of op `localhost`.

**Tijdens de demo:**
- Begin met "Voortgang opnieuw beginnen".
- Laat route A en B zien, en de introductie.
- Doe één fysieke missie, eventueel met de alternatieve opening.
- Laat het digitale dossier zien en daarna de eindmissie.
- Benoem eerlijk dat de inhoud concept is (§7) en dat de route nog niet is gemeten.

## 16. Definitieve versie en Git-referentie

- Branch: `fase-12-educatief-prototype`. Niet gepusht en niet samengevoegd met `main`.
- Commits:
  - `98d15ba`: fase 11–12;
  - `4807584`: stand vóór fase 13. Bevat de oorspronkelijke routes, quiz B en de teksten.
- Commit van fase 13: zie `git log` (bericht "Finalize prototype (phase 13)").
- Appversie in de app: `0.1.0`. Pakketversie: `1.0.0+1`.
- `.gitconfig` (persoonlijke gegevens) is bewust niet gecommit.
- Alle eerdere rapporten, nulversies en testresultaten staan ongewijzigd in `docs/`.
