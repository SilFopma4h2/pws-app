// AANPASBARE PWS-INHOUD
// Route A en Route B. Pas `locationIds` aan om locaties te verplaatsen of
// de volgorde te veranderen. De eerste id is het startpunt, de laatste id is
// de plek van de eindmissie. Gebruik de id's uit lib/data/locations.dart.

import '../models/location_text_model.dart';
import '../models/mission_model.dart';
import '../models/route_model.dart';
import 'final_mission.dart';
import 'location_texts.dart';
import 'missions.dart';
import 'phase11_educational_content.dart';
import 'quizzes.dart';

// Fase 11: MS02–MS06 vervangen de oude missie en tekst van dezelfde locatie.
// MS05 heeft geen gecontroleerde locatie en is daarom een digitaal dossier.
// MS07 is de digitale eindmissie; de oude eindmissies blijven in
// final_mission.dart (en in Git) bewaard als `finalMission`.
Map<String, LocationText> _texts(
  Map<String, LocationText> base,
  Map<String, Phase11Dossier> dossiers,
) => {
  ...base,
  for (final e in dossiers.entries)
    if (base.containsKey(e.key)) e.key: e.value.toText(),
};

Map<String, Mission> _missions(
  Map<String, Mission> base,
  Map<String, Mission> phase11,
) => {
  ...base,
  for (final e in phase11.entries)
    if (base.containsKey(e.key)) e.key: e.value,
};

final List<RouteModel> routes = [
  RouteModel(
    id: 'route_a',
    title: 'Route A',
    subtitle: 'De perimeter van Oosterbeek',
    description:
        'Volg de Britse verdediging door Oosterbeek: van het hoofdkwartier '
        'via de Mortierput, het Witte Huis, de begraafplaats en de Oude Kerk '
        'naar de brug in Arnhem. '
        'Voor de basisschool.',
    locationIds: [
      'hartenstein',
      'mortierput',
      'dreyeroord',
      'cemetery',
      'oude_kerk',
      'airborne_bridge',
      'john_frostbrug',
    ],
    estimatedDistance: 'ca. 12 km',
    estimatedDuration: 'ca. 3,5 uur',
    difficulty: 'Basisschool',
    texts: _texts(locationTextsA, phase11DossiersA),
    missions: _missions(missionsA, phase11MissionsA),
    finalMission: finalMissionA,
    intro: phase11IntroA,
    digitalMissions: {
      'oorlogsmonument_oosterbeek':
          phase11MissionsA['oorlogsmonument_oosterbeek']!,
    },
    finalMissionBuilder: (designs) => buildPhase11FinalMission(
      advanced: false,
      completedDesignIds: designs,
    ),
    preQuiz: preQuizA,
    postQuiz: postQuizA,
  ),
  RouteModel(
    id: 'route_b',
    title: 'Route B',
    subtitle: 'Over de Rijn naar de brug',
    description:
        'Ontdek waarom de Rijn zo’n grote rol speelde: van Hartenstein door '
        'de perimeter van Oosterbeek naar de brug en de verhalen van '
        'Arnhem. '
        'Voor de middelbare school.',
    locationIds: [
      'hartenstein',
      'mortierput',
      'dreyeroord',
      'cemetery',
      'oude_kerk',
      'drielse_veer',
      'airborne_bridge',
      'john_frostbrug',
    ],
    estimatedDistance: 'ca. 15 km',
    estimatedDuration: 'ca. 4,5 uur',
    difficulty: 'Middelbare school',
    texts: _texts(locationTextsB, phase11DossiersB),
    missions: _missions(missionsB, phase11MissionsB),
    finalMission: finalMissionB,
    intro: phase11IntroB,
    digitalMissions: {
      'oorlogsmonument_oosterbeek':
          phase11MissionsB['oorlogsmonument_oosterbeek']!,
    },
    finalMissionBuilder: (designs) => buildPhase11FinalMission(
      advanced: true,
      completedDesignIds: designs,
    ),
    preQuiz: preQuizB,
    postQuiz: postQuizB,
  ),
];

RouteModel? routeById(String? id) {
  for (final r in routes) {
    if (r.id == id) return r;
  }
  return null;
}
