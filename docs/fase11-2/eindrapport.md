# Fase 11.2 — afronding en koppeling MS02–MS06

Datum: 30 november 2026. Status: gekoppeld in de code; inhoud blijft concept.

## Uitgangspunt
Claude Code nam het werk van Codex over. Codex had `lib/data/phase11_educational_content.dart` (MS02–MS07) geschreven, maar niets gekoppeld en geen rapport gemaakt. Er is geen Codex-transcript; dit verslag volgt uit de code en docs.

## Uitgevoerd
1. Omgeving hersteld met `flutter pub get` (`pubspec.lock` ongewijzigd). `flutter analyze` ging van 505 meldingen naar 8 info-meldingen, zonder fouten.
2. Verouderde test `logic_test.dart` ("completing a mission unlocks the next location") aangepast aan het model: MS01 telt via `educationCompletedMissionIds`.
3. MS02–MS06 gekoppeld in `lib/data/routes.dart`: missies en teksten vervangen die van dezelfde locatie.
   - Route A: `oude_kerk` (MS02), `cemetery` (MS06).
   - Route B: `oude_kerk` (MS02), `drielse_veer` (MS03), `dreyeroord` (MS04), `cemetery` (MS06).
4. De bestaande `clueId`'s zijn behouden in de nieuwe missies, zodat het missieboek niet verandert: `clue_perimeter` (MS02), `clue_remembrance` (MS06), `clue_river` (MS03), `clue_white_house` (MS04).
5. `Phase11Dossier.toText()` toegevoegd en `test/phase11_wiring_test.dart` geschreven.

## Tests
`flutter analyze`: 0 fouten, 8 info-meldingen (stijl). `flutter test`: 51 geslaagd, 0 gefaald.
Dit zijn structuur- en schermtests. Ze bewijzen geen historische juistheid, geen didactische kwaliteit en geen werking op een apparaat.

## Bewust niet gedaan
- **MS05 (oorlogsmonument)** heeft geen locatie in `locations.dart` en de app heeft geen scherm voor digitale missies. Blijft ongekoppeld.
- **MS07 / `buildPhase11FinalMission`** vervangt de bestaande eindmissie en is niet gekoppeld. Dat is een ontwerpbesluit (zie `docs/fase11-1/voorstel-onafhankelijke-eindmissie.md`).
- `phase11IntroA/B` worden nog niet getoond.
- Coördinaten, volgorde van de routes en afbeeldingen zijn niet gewijzigd.
- Er is niet gecommit.

## Open vóór echt gebruik
- Beoordeling van de teksten en bronnen door de leerlingen en de begeleider.
- Praktische en veiligheidscontrole van de fysieke stops. MS03 en MS04 zijn alleen digitaal bedoeld.
- Besluit over MS05, MS07 en de introductie.
- Test op een echt apparaat en een release-build.
