# Fase 11 — proefmissie MS01 Hartenstein A/B

Datum: 30 november 2026. Status: geïmplementeerd als conceptproef, nog niet volledig technisch gevalideerd en nog niet door beide leerlingen goedgekeurd.

## 1. Uitgangspunt en afbakening

Het volledige ontvangen inhoudspakket is gelezen en opgeslagen als `Missie_Market_Garden_fase11_inhoudspakket.md`. Dat bestand ontbrak bij de start. De bewaarde versie beschrijft de aangeleverde concepten; dit verslag beschrijft wat daadwerkelijk is veranderd.

De audit uit `docs/audit-2026-11-30/audit.md` blijft het uitgangspunt. Bij de start stonden al 18 gewijzigde bestanden in de werkboom. Die uitgangsstand is bewaard via commitreferentie `4822312a8bb5e61697bbd304abdf236be64eb9d4` plus `docs/audit-2026-11-30/nulversie.patch`.

Er is alleen een inhoudelijke proefimplementatie voor **MS01 A/B** gemaakt. De bestaande kleuren, lettertypen, dossierkaarten, route-ID's, locaties, coördinaten, afbeeldingen en navigatiegegevens zijn behouden. De vergelijking met de nulversie heeft ook bevestigd dat de overige missie- en locatieteksten gelijk zijn gebleven. Het machineleesbare bewijs staat in `testresultaten-ms01.json`.

Er zijn geen nieuwe fysieke routes geactiveerd. De onafhankelijke eindmissie, overslaan van ongeschikte stops en MS02–MS07 blijven vervolgstappen na de beoordeling van deze proef. De bestaande eindmissie is dus nog niet fase-11-conform.

Er is geen nieuwe commit gemaakt: de uitgangsstand bevatte al niet-gecommitte werkzaamheden. Er is niets gestaged en er is geen auteurschap over die bestaande wijzigingen overgenomen. Deze ontwikkelstap is geregistreerd via dit verslag, het testlog en de bestandswijzigingen. Screenshots vóór en na de proef zijn niet gemaakt: de app kon hier niet opnieuw worden gestart/gebouwd. Visuele controle blijft open.

## 2. Auditresultaten en noodzakelijke verbeteringen

| Auditpunt | Nodig voor deze proef | Wat nu is gedaan / wat open blijft |
|---|---|---|
| Gesloten antwoorden zijn ongeschikt voor vrije historische reflectie. | Een afzonderlijke, ongescoorde opdrachtvorm. | `reflection` toegevoegd met neutrale feedback en vrije afronding; geen tekstmatch. |
| Missies hebben geen traceerbare doelen of inhoudsstatus. | Concrete proefdoelen en zichtbare conceptstatus. | Metadata en een dossierkader voor MS01 toegevoegd. Centrale L-definities ontbreken nog. |
| Bronverwijzingen gaan vooral naar homepages. | Specifieke pagina's, broncodes, vindplaats en controlevoorbehoud. | B001, B006, APP01 aan beide proefmissies gekoppeld. Leerlingcontrole staat open. |
| Developer Mode blijft via zeven tikken in release bereikbaar. | Testhulpmiddelen afschermen voor reguliere versies. | Toegang, opgeslagen ontgrendeling en activering begrensd tot debug. Release-/profile-uitvoering niet getest. |
| Flutter-testnulmeting is geblokkeerd. | Bestaande tests behouden, gerichte tests toevoegen en beperktere controles eerlijk onderscheiden. | 36 directe Dart-model-/datacontroles geslaagd. De 37 voorziene Flutter-testgevallen blijven onuitgevoerd. |
| Opslagfouten, veiligheidsrouter en ongefundeerde eindquizclaims. | Afzonderlijke kleine vervolgwijzigingen en tests. | Niet opgelost in deze MS01-proef; dit blijven bekende auditpunten vóór een leerlingproef. |
| Routepunten worden met rechte lijnen verbonden; eindmissie is fysiek gekoppeld. | Praktijkgegevens en een afzonderlijke structuurwijziging. | Route en eindmissie bewust behouden totdat deze proef is beoordeeld. Geen veilige route verklaard. |

## 3. Mapping van ontwerp-ID's naar de bestaande app

| Ontwerp | Bestaande code | Besluit in deze stap |
|---|---|---|
| MS01 | Locatie `hartenstein`; A `m_hartenstein_a`; B `m_hartenstein_b` | Beide varianten aangepast; code-ID's behouden. |
| MS02 | `oude_kerk` | Niet aangepast. |
| MS03 | `drielse_veer` is bestaand, maar huidige gegevens noemen Driel. Het nieuwe voorstel verlangt een goedgekeurde stop aan de Oosterbeekse kant. | Geen gelijkstelling van fysieke stop en geen verplaatsing. Praktische gegevens en akkoord nodig. |
| MS04 | `dreyeroord`, nu op A en B; voorstel alleen B/voorwaardelijk. | Niet uit A verwijderd en geen route aangepast. |
| MS05 | Geen equivalent aangetroffen voor Oorlogsmonument Oosterbeek. | Geen nieuwe locatie gemaakt; niet verwarren met `cemetery`. |
| MS06 | `cemetery` | Niet aangepast. |
| MS07 | `m_final_a` / `m_final_b`, nu bij `john_frostbrug` | Onafhankelijke eindmissie nog niet geïmplementeerd. |

De bestaande stops `mortierput`, `airborne_bridge` en `john_frostbrug` blijven ook aanwezig.

## 4. De proefmissie voor beide niveaus

### A — Basis

Het dossier legt de vroegere hoofdkwartierfunctie en de huidige museumfunctie uit, zoals aangeleverd. De vraag is: **Welke functie had Hartenstein in 1944?**

- Museum — onjuist volgens het ingestelde antwoord.
- Brits hoofdkwartier — juist, index `1` omdat de computer vanaf nul telt.
- Gemeentehuis — onjuist volgens het ingestelde antwoord.

De hint verklaart wat een hoofdkwartier is. Feedback legt het verschil tussen de vroegere militaire functie en de huidige museumfunctie uit. De afronding vraagt de leerling dit verschil zelf te verwoorden; er wordt geen aangetoonde leerwinst geclaimd.

Concrete lokale proefdoelen:

1. De leerling kan de functie van Hartenstein in 1944 benoemen.
2. De leerling kan toen en nu vergelijken.
3. De leerling kan uitleggen dat de functie van een gebouw kan veranderen terwijl de geschiedenis bewaard blijft.

De meerkeuzevraag controleert vooral doel 1. De mondelinge uitleg van doel 2 en 3 moet nog door leerlingen/docent worden beoordeeld.

### B — Verdieping

De vraag is: **Waarom is een historisch gebouw én aanvullende informatie nodig om Market Garden te begrijpen?**

De leerling kan rustig nadenken, het antwoord bespreken of een optionele notitie typen. Ook zonder tekst kan de leerling voorbeeldargumenten bekijken en daarna expliciet afronden. De notitie wordt niet opgeslagen, verzonden of inhoudelijk nagekeken door deze nieuwe code.

De voorbeeldfeedback bevat beide aangeleverde argumenten: het gebouw maakt het verleden zichtbaar; bronnen en uitleg helpen de vroegere functie en bredere context te begrijpen. Het scherm toont geen automatische uitspraak als “Goed gezien!” of “Nog niet helemaal.” bij deze reflectie.

Concrete lokale proefdoelen:

1. Uitleggen wat een historische locatie zichtbaar maakt en waarom aanvullende bronnen nodig zijn.
2. De locatie verbinden met de vroegere functie en de bredere context van Market Garden.

Het afronden van de reflectie registreert alleen voortgang. Het bewijst niet dat deze leerdoelen zijn behaald.

### Gamification en respectvolle interactie

De bestaande dossierpresentatie, voortgang en aanwijzing blijven bruikbaar. De proef voegt geen punten, tijdsdruk, competitie of gewelddadige simulatie toe. De uitdaging bij B zit in redeneren en het verbinden van bronnen en een plaats. Een reflectie krijgt daarom geen automatisch goed/fout-oordeel.

## 5. Bronnen en inhoudelijke controle

Op 30 november 2026 zijn de drie aangeleverde MS01-bronpagina's door de AI geraadpleegd. De geraadpleegde passages ondersteunen het beperkte dossieronderwerp. Dit vervangt de gevraagde controle en goedkeuring door beide leerlingen niet.

| Code | Specifieke bron en vindplaats | Voorlopige koppeling | Leerlingcontrole |
|---|---|---|---|
| B001 | NIMH, `Operatie Market Garden`; inleiding en uitleg van Market/Garden. URL staat in het inhoudspakket en bronregister. | Bredere geallieerde context. | Open. |
| B006 | Airborne Museum, `De Slag om Arnhem`; onderdelen Market Garden en Villa Hartenstein. | Context en relatie tussen hoofdkwartier en huidig museum. | Open. |
| APP01 | Airborne Museum, `Villa Hartenstein`; inleiding, functie in 1944 en Oprichting museum. | Functie van het gebouw toen en nu. | Open. |

In de app worden broncode, titel, organisatie, een korte vindplaats, volledige URL en de melding “Conceptbron — relevante passages nog door beide leerlingen te controleren” getoond. De bronlink opent alleen na een bewuste tik. Er zijn geen nieuwe historische afbeeldingen toegevoegd en er is geen licentiecontrole van de bestaande foto afgerond.

De opmerking uit het pakket dat broningangen gecontroleerd zijn, betekent niet dat alle historische beweringen in alle MS01–MS07 zijn goedgekeurd. Alleen de drie MS01-ingangen zijn in deze stap geraadpleegd; de overige bronpagina's zijn niet opnieuw onderzocht.

## 6. E-eisen en leerdoelcodes

Het pakket koppelt MS01 aan **E01, E02, E03, E04, E05, E08 en E17** en aan **L01, L02, L03 en L10**. Deze codes staan op beide missies in de data en zijn in de beperkte modelcontrole gecontroleerd op aanwezigheid.

De volledige oorspronkelijke definities van E01–E20 en L01–L12 zijn nog niet aangeleverd of gevonden. Daarom:

- De E-codes zijn overgenomen koppelingen uit het pakket, geen verklaring dat aan de eisen wordt voldaan.
- De concrete proefdoelen zijn expliciet lokale uitwerkingen, geen verzonnen definities van de centrale L-codes.
- De formele beoordeling van E01–E20 blijft open. Ook de overige E-codes zijn niet ineens afgedekt door deze proef.
- De ontwikkelmodusafscherming volgt de expliciete implementatiecontrole uit het pakket; de definitieve E-koppeling daarvan kan pas na ontvangst van de eisenlijst worden ingevuld.

## 7. Bestandswijzigingen en technische keuzes

| Bestanden | Wat en waarom | Koppeling en controle |
|---|---|---|
| `lib/data/missions.dart`, `lib/data/location_texts.dart` | Alleen Hartenstein A/B vervangen door pakketinhoud en concrete proefdoelen. Bestaande locatie-, missie- en eerste taak-ID's behouden. | MS01; pakketlabels E01–E05, E08, E17. Model-/datacontroles geslaagd; scherm-/didactische controle open. |
| `lib/models/mission_model.dart` | Reflectietype en optionele concept-, doel-, bron- en E-metadata. Bestaande missies hoeven deze velden niet in te vullen. | Ondersteunt MS01 zonder andere missies te herschrijven. Beperkte Dart-analyse geslaagd. |
| `lib/models/source_model.dart`, nieuw `lib/data/historical_sources.dart` | Optionele broncode, vindplaats en reviewnotitie; drie specifieke MS01-bronnen. | MS01-bronverantwoording; leerlinggoedkeuring open. |
| Nieuw `lib/widgets/missions/reflection_task.dart` | Vrije reflectie met optionele notitie en expliciete knop voor voorbeeldargumenten. Notitie alleen in schermgeheugen. | MS01 B. Twee widgetvarianten geschreven; uitvoering open. |
| `lib/widgets/missions/task_view.dart`, `mission_runner.dart` | Reflectie naar eigen widget leiden en een neutraal feedbackpad gebruiken. `isCorrect` wordt voor reflectie niet aangeroepen. | Bestaande acht opdrachtvormen blijven behouden; volledige regressietest open. |
| Nieuw `lib/widgets/missions/mission_context.dart` | Bestaande dossierstijl gebruiken voor conceptstatus, proefdoelen, observatievoorwaarde, bronnen en overgangsnotitie. | Zichtbare beoordelingsstatus voor MS01. Visuele controle open. |
| `lib/screens/location/location_screen.dart`, `lib/widgets/common/sources_sheet.dart` | MS01-metadata en specifieke missiebronnen tonen. Andere locaties behouden hun eigen bronnen. Op de locatiepagina staat één bronnenknop. | MS01; widgettest voor bronweergave geschreven, niet uitgevoerd. |
| `lib/config/app_config.dart`, `lib/providers/providers.dart`, `lib/screens/settings/settings_screen.dart` | Developer Mode alleen in debug toestaan, ook bij opgeslagen ontgrendeling of zeven tikken. | Expliciete fase-11-implementatiecontrole; E-koppeling nog vast te stellen. Twee tests geschreven; release/profile open. |
| `test/logic_test.dart` | Generieke antwoordtests losgemaakt van Hartenstein-inhoud; echte accentinvoer; reflectiestructuur en ontwikkelmodusgrens toegevoegd. | Dekking behouden tijdens inhoudswijziging. Flutter-uitvoering open. |
| `test/flow_test.dart` | A-doorloop controleert nu beide onjuiste opties, hint, goede optie en voortgang. | MS01 A; Flutter-uitvoering open. |
| Nieuw `test/phase11_hartenstein_test.dart` | Metadata, routebehoud en B met lege/vrije tekst, bronnen, afronding, voortgang en herladen. | MS01 A/B; Flutter-uitvoering open. |
| Nieuw `test/phase11_hartenstein_smoke.dart` | Direct uitvoerbare beperkte controle van echte missiegegevens en modelgedrag, zonder Flutter-packages. | 36 controles daadwerkelijk geslaagd. Geen bewijs voor UI, GPS of opslag. |
| `README.md`, nieuw inhoudspakket, dit verslag en `testresultaten-ms01.json` | Inhoud, afwijkingen, keuzes, tests, eigen bijdrage en open beoordeling vastleggen. | Procesafspraken fase 10/11; geen formele E-goedkeuring. |

### Code-uitleg op HAVO 5-niveau

Bij een meerkeuzevraag vergelijkt `isCorrect` de gekozen optie met het ingestelde antwoord. Voor een reflectie is zo'n vergelijking niet passend: verschillende goed onderbouwde antwoorden zijn mogelijk. Daarom heeft een reflectie `isAutomaticallyAssessed == false`. Als code haar toch automatisch probeert na te kijken, geeft het model bewust een foutmelding aan de ontwikkelaar.

`MissionRunner` controleert eerst het soort opdracht. Bij reflectie toont hij meteen de neutrale voorbeeldfeedback. Pas de afzonderlijke knop “Missie afronden” registreert voltooiing via de bestaande voortgangslogica. De optionele notitie zit alleen in de tekstcontroller van het scherm en komt niet in `ProgressState` of `StorageService` terecht.

De nieuwe metadata verandert niet hoe de route wordt gereden. `designId: 'MS01'` is een label naast de bestaande code-ID; het vervangt `hartenstein` niet. Zo blijft opgeslagen voortgang dezelfde locaties herkennen.

## 8. Werkelijk uitgevoerde tests

De volledige commando's, uitvoer en exitcodes staan in `testresultaten-ms01.json`.

| Controle | Werkelijke uitkomst |
|---|---|
| Directe Dart-uitvoering van `test/phase11_hartenstein_smoke.dart` | Exit 0; 36 beperkte model-/datacontroles geslaagd. A: alle opties, geen keuze en meerdere keuzes. B: geen automatische beoordeling, ook niet bij lege/vrije tekst. Verder ID's, conceptstatus, bron- en doelmetadata. |
| Directe Dart-analyse van de twee aangepaste modellen, bronregister, missiegegevens en smoke-file | Exit 0; `No issues found!`. Dit is alleen het genoemde package-onafhankelijke deel, geen schone analyse van de gehele Flutter-app. |
| Eindcontrole formattering van `lib` en `test` | Exit 0; 67 bestanden, 0 wijzigingen nodig. Waarschuwing: ontbrekende `flutter_lints/flutter.yaml`. Tijdens de voorafgaande formatteerstap zijn drie gewijzigde bestanden geformatteerd. |
| `git diff --check` | Exit 0; geen witruimteproblemen in bijgehouden wijzigingen. |
| Vergelijking met gereconstrueerde nulversie | Routes, locaties/coördinaten, aanwijzingen, quizzen, eindmissies, thema, router, GPS, navigatie, opslagmodel/-service en niet-Hartenstein-inhoud gelijk gebleven. Zie de afzonderlijke booleans in het testlog. |
| Volledige `flutter test --no-pub --reporter expanded` | Exit 1 vóór testuitvoering. SDK-cache kan `engine.stamp.tmp.*` en `engine.realm` niet schrijven: `Operation not permitted`. Geen Flutter-test geslaagd verklaard. |
| `flutter analyze --no-pub` | Exit 1 vóór analyse door dezelfde SDK-cacheblokkade. Volledige Flutter-analyse blijft open. |

Er zijn nu **37 voorziene Flutter-testgevallen**: 30 uit de bestaande suite, twee voor ontwikkelmodus, drie MS01-model-/metadata-/routecontroles en twee B-schermvarianten. De twee B-varianten ontstaan uit dezelfde testlus met lege en vrije tekst. Er zijn deze fase **nul Flutter-testgevallen uitgevoerd**. De 36 geslaagde directe controles zijn een afzonderlijke, beperktere controle en mogen niet bij die 37 als geslaagd worden opgeteld.

De eerste versie van de nieuwe smoke-test had een onjuiste nullable aanname in de testcode. Die is gecorrigeerd en daarna opnieuw uitgevoerd. Er is geen appfout weggeschreven als geslaagde test.

De testomgeving blijft bovendien onvolledig: bij de nulmeting verwezen 77 packages naar niet-bestaande lokale mappen. Er zijn geen SDK-reparaties, package-installaties, upgrades of rechtenwijzigingen gedaan.

### Afzonderlijke open beoordelingen

| Soort | Status |
|---|---|
| Automatische model-/datacontrole | Beperkt geslaagd zoals hierboven; geen volledige appvalidatie. |
| Automatische Flutter-tests | Geschreven/aangepast; uitvoering geblokkeerd en open. |
| Handmatige technische tests | Open: echte routekeuze, schermen, bronlinks, kleine/grote tekst, voortgang na echte appherstart, release/profile en offline gedrag. De B-widgettest gebruikt vooraf ontdekte GPS-status om reflectie apart te testen. |
| Historische broncontrole | AI heeft drie broningangen/passages geraadpleegd; controle en goedkeuring door beide leerlingen staat open. Bestaande foto/licentiecontrole ook open. |
| Didactische beoordeling | Open: formuleringen, niveauverschil, argumentatie, proefdoelen en begrijpelijkheid door beide leerlingen/docent beoordelen. Geen aangetoonde leerwinst. |
| Praktische routecontrole | Open: geen stop veilig verklaard, geen route gefietst en geen nieuwe coördinaten of navigatiegegevens toegevoegd. |

## 9. Bekende beperkingen en overgang naar de oude app

1. **Oude afstandsaanwijzing:** `clue_distance` blijft behouden omdat de bestaande eindmissies haar gebruiken. De nieuwe Hartenstein-inhoud onderbouwt die afstand niet opnieuw. Daarom is op de proef een zichtbare overgangsnotitie toegevoegd. De aanwijzing is geen nieuw gecontroleerd MS01-leerresultaat.
2. **Bestaande voortgang:** een eerder afgeronde Hartenstein blijft voltooid, omdat opslag per locatie-ID werkt. Er is geen stilzwijgende reset of opslagmigratie gedaan. Gebruik voor de proef een apart testprofiel of kies bewust de bestaande reset na het veiligstellen van nodige gegevens.
3. **Herstart:** voltooiing gebruikt de bestaande opslag; tussentijdse taakstatus en reflectienotitie worden niet bewaard. De geschreven B-widgettest hermaakt de widgetboom met dezelfde lokale opslag; dat is nog geen uitgevoerde echte toestelherstarttest.
4. **Opslagbetrouwbaarheid:** het bestaande niet-afwachten van opslag en ontbreken van foutfeedback is niet opgelost. Er mag nog niet worden beloofd dat voortgang onder alle omstandigheden behouden blijft.
5. **Overige auditpunten:** centrale veiligheidsbevestiging en positieve eindquizclaims blijven open. Geen echte gebruikerstest starten voordat veiligheid, toestemming en begeleiding zijn geregeld en de relevante technische blokkades zijn beoordeeld.
6. **Eindmissie:** nog gekoppeld aan de bestaande laatste fysieke locatie. Een onafhankelijke eindmissie vraagt straks aparte verplichte-missiecriteria; anders dreigt de laatste echte stop te verdwijnen of onbedoeld te worden overgeslagen. Dat wordt na jullie proefbeoordeling afzonderlijk uitgewerkt.
7. **Ontwikkelmodus:** de code sluit release en profile uit, maar een echte buildcontrole is niet uitgevoerd. Debug-builds blijven uitsluitend voor ontwikkeling.

## 10. Eigen bijdrage, AI-bijdrage en beoordeling

| Bijdrage | Werkelijke registratie |
|---|---|
| Aangeleverd door jullie | Inhoudspakket, A/B-vraagvormen, broningangen, ontwerp-ID's, leerdoel-/eislabels en voorwaarden voor routes, veiligheid en review. |
| Uitgevoerd door AI | Vergelijking met audit, drie parallelle deelonderzoeken, code voor MS01 en reflectie/metadata, bronweergave, debuggrens, testuitbreiding en documentatie. |
| Nog door beide leerlingen | Historische passages en fotoherkomst controleren; tekst en doelen beoordelen; argumenten voor B ontwikkelen; code uitleggen; technische tests uitvoeren; keuzes over vervolg en feedback beoordelen. |
| Commit | Nog niet gemaakt; bestaande onvoltooide werkstand niet samengevoegd met een nieuwe commit. |

### Kleine praktische taken bij de belangrijkste wijzigingen

- **Antwoordcontrole A:** kies alle drie de opties. Leg uit waarom correct antwoord B in de code index `1` heeft. Verwoord daarna zelf het verschil tussen toen en nu.
- **Reflectie B:** formuleer eerst twee eigen argumenten zonder de voorbeelden te lezen. Probeer daarna een lege notitie en een eigen tekst. Leg in `MissionRunner` uit waarom afronding geen goed/fout-oordeel is. Laat de voorbeeldargumenten inhoudelijk door de ander beoordelen.
- **Bronnen:** open B001, B006 en APP01 en noteer per gebruikte bewering de precieze passage. Vul ieder apart je naam, datum, oordeel en twijfelpunten in; alleen bereikbaarheid van een link is onvoldoende.
- **Voortgang:** voltooi MS01 in een afzonderlijke testopslag, sluit de app volledig en controleer na herstart welke gegevens terugkomen. Leg uit waarom een reflectienotitie niet terugkomt. Registreer wat werkelijk gebeurt.
- **Ontwikkelmodus:** wijs de drie grenzen aan: buildinstelling, provider en activering. Controleer later in debug én release dat het afgesproken gedrag optreedt; een gelezen `kDebugMode` is geen uitgevoerde releasetest.

### Beoordelingsformulier — nog in te vullen

| Onderdeel | Leerling 1: naam/datum/oordeel | Leerling 2: naam/datum/oordeel | Wijziging nodig / besluit |
|---|---|---|---|
| Historische tekst en bronpassages A/B | Open | Open | Open |
| Begrijpelijkheid A en uitdaging B | Open | Open | Open |
| Concrete proefdoelen en vraagvorm | Open | Open | Open |
| Voorbeeldfeedback zonder automatische beoordeling | Open | Open | Open |
| Overgang oude aanwijzing/eindmissie | Open | Open | Open |
| Code-uitleg en eigen praktische test | Open | Open | Open |
| Akkoord voor verwerking MS02–MS07 | Open | Open | Wachten op expliciet oordeel over deze proef |

## 11. Volgende stap na jullie beoordeling

Verwerk eerst de concrete feedback op MS01. Herstel op de normale ontwikkelomgeving de mogelijkheid om Flutter te testen en voer de geschreven tests en handmatige schermcontrole uit. Lever daarnaast de volledige E01–E20- en L01–L12-definities aan.

Pas daarna worden de overige missies en de onafhankelijke eindmissie in afzonderlijke stappen uitgewerkt. Nieuwe fysieke stops, volgordes en routegegevens blijven afhankelijk van jullie toestemming, praktische controle en passende begeleiding. Een concept in het inhoudspakket is geen geactiveerde of goedgekeurde route.
