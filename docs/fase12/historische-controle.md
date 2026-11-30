# Historische controlelijst

Doel: elke historische bewering die de app **nu toont** controleren met een bron. Teksten die door fase 11 zijn vervangen, staan hier niet in: de oude begraafplaats-, Oude Kerk- en Drielse Veer-missies en de oude eindmissie.

Werkwijze per regel:
1. Open de bron.
2. Zoek de passage.
3. Vul het oordeel in: ✅ klopt / ✏️ aanpassen (schrijf de juiste tekst erbij) / ❌ verwijderen.
4. Noteer wie het heeft gecontroleerd.

Wordt een bewering niet door de bron gedekt, dan geldt "aanpassen" of "verwijderen". Niet zelf aanvullen zonder bron.

## Bronnen

| Code | Bron | Link |
|---|---|---|
| B001 | NIMH, Operatie Market Garden | https://www.nimh.nl/militaire-geschiedenis-van-nederland/webthemas/bevrijding-van-nederland-1944-1945/grote-lijnen/operatie-market-garden |
| B006 | Airborne Museum, De Slag om Arnhem | https://www.airbornemuseum.nl/ontdek/de-slag-om-arnhem |
| APP01 | Airborne Museum, Villa Hartenstein | https://www.airbornemuseum.nl/ontdek/villa-hartenstein |
| APP02 | Oude Kerk Oosterbeek, Architectuur | https://www.oudekerkoosterbeek.nl/architectuur/ |
| APP03 | Oude Kerk Oosterbeek, Geschiedenis | https://www.oudekerkoosterbeek.nl/geschiedenis/ |
| B003 | Van der Schouw, Luchtlanding en bevrijding. Renkum 1944/45 | https://www.oud-renkum.nl/luchtlanding-en-bevrijding-renkum-1944-45/ |
| B025 | 4 en 5 mei, Oosterbeek oorlogsmonument | https://www.4en5mei.nl/oorlogsmonumenten/zoeken/329/oosterbeek-oorlogsmonument |
| B013 | Airborne Memorial Service, Geschiedenis | https://airbornememorialservice.nl/geschiedenis/ |
| B060 | Veterans Affairs Canada, Arnhem Oosterbeek War Cemetery | https://veterans.gc.ca/en/remembrance/memorials/overseas/arnhem-oosterbeek-war-cemetery |
| APP04 | Gemeente Overbetuwe, Veerdiensten | https://www.overbetuwe.nl/veerdiensten |
| B064 | 4 en 5 mei, Memorial Dreyeroord | https://www.4en5mei.nl/oorlogsmonumenten/zoeken/4727/oosterbeek-memorial-dreyeroord |
| B073 | Van Grunsven Groep, Het Gastenhuis | https://www.grunsvengroep.nl/projecten/zorgen/het-gastenhuis/ |

## 1. Nieuwe fase-11-inhoud (beide routes)

Bestand: `lib/data/phase11_educational_content.dart`, en voor MS01 `missions.dart`.

| # | Bewering in de app | Waar | Bron | Oordeel | Door |
|---|---|---|---|---|---|
| H01 | In 1944 was Nederland bezet door nazi-Duitsland; in september begon Operatie Market Garden | Introductie A/B | B001 | | |
| H02 | Market = luchtlanding om bruggen in te nemen; Garden = opmars van het grondleger; beide afhankelijk van elkaar | Introductie A/B | B001 | | |
| H03 | Doel: rivierovergangen veroveren en over de Rijn doorstoten, in de hoop de oorlog sneller te beëindigen | Introductie B | B001 | | |
| H04 | Bij Arnhem kwam het grondleger niet op tijd; de doorbraak lukte niet | Introductie A | B001/B006 | | |
| H05 | Landingen op afstand van de brug en problemen met aanvoer en versterking bemoeilijkten de operatie | Introductie B, MS07-B | B006 | | |
| H06 | Inwoners van het dorp Renkum moesten schuilen en evacueren; terugkeer en herstel kwamen later | Introductie A/B, MS05, MS07-B | B003 | | |
| H07 | Hartenstein was een Brits hoofdkwartier tijdens de Slag om Arnhem en is nu een museum | MS01 | APP01 | | |
| H08 | De Oude Kerk bestond al lang vóór WO2, raakte in 1944 en de evacuatietijd zwaar beschadigd en werd na de oorlog hersteld | MS02 | APP02/APP03 | | |
| H09 | Rivierovergangen speelden een belangrijke rol; nu verbindt een veer Driel met de omgeving van Oosterbeek | MS03 (B) | B001, APP04 | | |
| H10 | Hotel Dreyeroord speelde in september 1944 een rol bij de gevechten; het oorspronkelijke hotel bestaat niet meer | MS04 (B) | B064 | | |
| H11 | De locatie heeft nu een woonzorgfunctie (in de app al gemarkeerd als "nog te controleren") | MS04 (B) | B073 | | |
| H12 | Het monument in Oosterbeek herdenkt inwoners die tijdens de hele bezetting door oorlogshandelingen omkwamen | MS05 | B025 | | |
| H13 | Gerard van der Schouw schreef in 2001 zijn herinneringen aan september 1944 in het dorp Renkum op | MS05-B | B003 | | |
| H14 | Op de Airborne Begraafplaats worden geallieerde militairen herdacht | MS06 | B060 | | |
| H15 | In 1945 ontstond het idee dat kinderen bloemen op de graven leggen | MS06 | B013 | | |

## 2. Oudere teksten die nog in de app staan

Bestand: `lib/data/location_texts.dart`. Bij regels met **(C)** staat in de code al een `CONTROLEER`-notitie.

| # | Bewering in de app | Waar | Oordeel | Door |
|---|---|---|---|---|
| H16 | De mortierput ligt aan de Van Lennepweg en werd gebruikt door het 1st Battalion, The Border Regiment, aan de westkant van de perimeter | Mortierput A/B | | |
| H17 | Vanuit de put werd gevuurd op Duitse troepen die vanuit het noorden aanvielen | Mortierput A/B | | |
| H18 | De kuil is nog steeds in de grond te herkennen | Mortierput A/B | | |
| H19 | Hotel Dreyeroord heette bij de Britten "The White House"; Schotse soldaten (7th KOSB) vochten hier | Dreyeroord A | | |
| H20 | Op 21 september vielen de Duitsers het hotel aan ("Slag om het Witte Huis") en moesten de Schotten het verlaten | Dreyeroord A | | |
| H21 | De mensen van het hotel zaten tijdens de gevechten in de kelder | Dreyeroord A | | |
| H22 | **(C)** "Nu is dit een hotel": klopt dat met de huidige functie (zie H11)? Sloop en herbouw? | Dreyeroord A | | |
| H23 | **(C)** Korte levensverhalen van John Grayburn, Viktor Gräbner en Jacob Groenewoud (rol, dood bij de brug, medaille) | Airborne at the Bridge A/B | | |
| H24 | Op de avond van 17 september bereikte het 2e Bataljon van John Frost de noordkant van de brug; een aanval op de zuidkant mislukte | John Frostbrug A/B | | |
| H25 | **(C)** Op 18 september werd een aanval van Gräbner over de brug afgeslagen | John Frostbrug B | | |
| H26 | **(C)** Ongeveer 740 man hielden de noordkant drie dagen en nachten vast | John Frostbrug B | | |
| H27 | XXX Corps veroverde pas op 20 september de brug bij Nijmegen | John Frostbrug B, missie brug B | | |
| H28 | Op 21 september gaven de laatste verdedigers zich over | John Frostbrug A/B | | |
| H29 | Van de ruim 10.000 man van de divisie keerde minder dan een kwart terug | John Frostbrug B | | |
| H30 | De brug heet sinds 1977 John Frostbrug; hij werd later kapotgemaakt en na de oorlog herbouwd | John Frostbrug A/B | | |
| H31 | **(C)** Rollen van historische personen en tijdstippen in de missie Airborne at the Bridge B | `missions.dart` (missie airborne_bridge B) | | |
| H32 | **(C)** De reden voor de keuze van de landingsterreinen (luchtafweer, ongeschikte polder) | Quiz B (`quizzes.dart`) | | |
| H33 | Overige quizvragen en antwoorden A (6) en B (8) | `quizzes.dart` | | |
| H34 | "Na negen dagen strijd moesten de Britse en Poolse luchtlandingstroepen zich terugtrekken" | Info-scherm | | |

## 3. Beelden

| # | Controle | Oordeel |
|---|---|---|
| H35 | Foto's komen van Wikimedia Commons; licentie en maker staan op het Info-scherm. Klopt elke vermelding met de bronpagina? | |

## Afronding

- Aantal ✅ ____ / ✏️ ____ / ❌ ____
- Correcties doorgeven aan Miles: per regel de nummer, de oude tekst en de nieuwe tekst met bron.
- Gecontroleerd door: ____________ Datum: ________
- Eventueel nagekeken door de geschiedenisdocent: ____________
