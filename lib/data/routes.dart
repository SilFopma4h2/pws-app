// AANPASBARE PWS-INHOUD
// Route A en Route B. Pas `locationIds` aan om locaties te verplaatsen of
// de volgorde te veranderen. De eerste id is het startpunt. De eindmissie is
// digitaal en hangt niet aan een locatie. Gebruik de id's uit
// lib/data/locations.dart.
//
// Fase 13: Mortierput, Airborne at the Bridge en John Frostbrug zijn uit de
// routes gehaald (inhoud blijft in de databestanden en in Git, commit
// 4807584). Afstand en duur zijn nog niet gemeten en worden niet geschat.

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

/// Alleen missies van fysieke stops in deze route; fase-11-versies gaan voor.
Map<String, Mission> _missions(
  List<String> locationIds,
  Map<String, Mission> base,
  Map<String, Mission> phase11,
) => {for (final id in locationIds) id: ?(phase11[id] ?? base[id])};

const _distanceOpen = 'Afstand nog niet gemeten';
const _durationOpen = 'Duur nog niet gemeten';
const _stopsA = ['hartenstein', 'oude_kerk', 'cemetery'];
// Dreyeroord is volgens de leerlingen praktisch gecontroleerd (fase 13).
const _stopsB = ['hartenstein', 'oude_kerk', 'dreyeroord', 'cemetery'];

final List<RouteModel> routes = [
  RouteModel(
    id: 'route_a',
    title: 'Route A',
    subtitle: 'Oosterbeek in 1944',
    description:
        'Van het vroegere hoofdkwartier Hartenstein via de Oude Kerk naar de '
        'Airborne Begraafplaats, met een digitaal dossier over inwoners. '
        'Voor de basisschool.',
    locationIds: _stopsA,
    estimatedDistance: _distanceOpen,
    estimatedDuration: _durationOpen,
    difficulty: 'Basisschool',
    texts: _texts(locationTextsA, phase11DossiersA),
    missions: _missions(_stopsA, missionsA, phase11MissionsA),
    finalMission: finalMissionA,
    intro: phase11IntroA,
    digitalMissions: {
      'oorlogsmonument_oosterbeek':
          phase11MissionsA['oorlogsmonument_oosterbeek']!,
    },
    finalMissionBuilder: (designs) =>
        buildPhase11FinalMission(advanced: false, completedDesignIds: designs),
    preQuiz: preQuizA,
    postQuiz: postQuizA,
  ),
  RouteModel(
    id: 'route_b',
    title: 'Route B',
    subtitle: 'Oosterbeek, Renkum en de Rijn',
    description:
        'Van Hartenstein via de Oude Kerk en Memorial Dreyeroord naar de '
        'Airborne Begraafplaats, met digitale dossiers over de Rijnovergang '
        'bij Driel en over inwoners. Voor de middelbare school.',
    locationIds: _stopsB,
    estimatedDistance: _distanceOpen,
    estimatedDuration: _durationOpen,
    difficulty: 'Middelbare school',
    texts: _texts(locationTextsB, phase11DossiersB),
    missions: _missions(_stopsB, missionsB, phase11MissionsB),
    finalMission: finalMissionB,
    intro: phase11IntroB,
    // Drielse Veer: voorlopig digitaal, geen gecontroleerde stopplaats.
    digitalMissions: {
      'drielse_veer': phase11MissionsB['drielse_veer']!,
      'oorlogsmonument_oosterbeek':
          phase11MissionsB['oorlogsmonument_oosterbeek']!,
    },
    finalMissionBuilder: (designs) =>
        buildPhase11FinalMission(advanced: true, completedDesignIds: designs),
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
