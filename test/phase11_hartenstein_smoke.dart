// Beperkte automatische model-/datacontrole, zonder Flutter of packages.
// Uitvoeren: dart test/phase11_hartenstein_smoke.dart
// Dit controleert geen widgets, GPS, opslag of historische juistheid.
import '../lib/data/missions.dart';
import '../lib/models/mission_model.dart';

void main() {
  var checks = 0;
  void check(bool condition, String message) {
    checks++;
    if (!condition) throw StateError(message);
  }

  bool sameValues(Iterable<String> actual, List<String> expected) {
    final values = actual.toList();
    return values.length == expected.length &&
        values.every(expected.contains) &&
        values.toSet().length == values.length;
  }

  for (final entry in {'a': missionsA, 'b': missionsB}.entries) {
    final mission = entry.value['hartenstein']!;
    final label = 'MS01 ${entry.key.toUpperCase()}';
    check(mission.id == 'm_hartenstein_${entry.key}', '$label: code-ID');
    check(mission.clueId == 'clue_distance', '$label: bestaande aanwijzing');
    check(mission.designId == 'MS01', '$label: ontwerp-ID');
    check(
      mission.contentStatus == MissionContentStatus.concept,
      '$label: conceptstatus behouden',
    );
    check(
      sameValues(mission.learningGoalIds, ['L10']),
      '$label: alleen inhoudelijk passende actuele leerdoelkoppeling',
    );
    check(
      mission.learningGoals.isNotEmpty &&
          mission.learningGoals.every((goal) => goal.trim().isNotEmpty),
      '$label: concrete leerdoelen aanwezig',
    );
    check(
      sameValues(mission.requirementIds, [
        'E01',
        'E02',
        'E03',
        'E04',
        'E05',
        'E08',
        'E17',
      ]),
      '$label: aangeleverde eislabels; geen voldoenclaim',
    );
    check(
      sameValues(mission.sources.map((source) => source.code ?? ''), [
        'B001',
        'B006',
        'APP01',
      ]),
      '$label: broncodes',
    );
    check(
      mission.sources.every(
        (source) =>
            source.url?.startsWith('https://') == true &&
            source.reviewNote?.trim().isNotEmpty == true,
      ),
      '$label: broningang en nog uit te voeren controle zichtbaar',
    );
    check(
      mission.observationInstruction?.trim().isNotEmpty == true,
      '$label: observatie-instructie',
    );
  }

  final question = missionsA['hartenstein']!.tasks.single;
  check(question.type == MissionType.multipleChoice, 'MS01 A: meerkeuze');
  check(
    question.isAutomaticallyAssessed,
    'MS01 A: technische antwoordcontrole',
  );
  check(question.options.length == 3, 'MS01 A: drie opties');
  check(question.correctIndices.single == 1, 'MS01 A: antwoord B');
  for (var i = 0; i < question.options.length; i++) {
    check(question.isCorrect({i}) == (i == 1), 'MS01 A: antwoordoptie $i');
  }
  check(!question.isCorrect(<int>{}), 'MS01 A: geen keuze is niet correct');
  check(!question.isCorrect({0, 1}), 'MS01 A: twee keuzes zijn niet correct');

  final reflection = missionsB['hartenstein']!.tasks.single;
  check(reflection.type == MissionType.reflection, 'MS01 B: open reflectie');
  check(!reflection.isAutomaticallyAssessed, 'MS01 B: geen automatische score');
  check(reflection.acceptedAnswers.isEmpty, 'MS01 B: geen tekstmatchlijst');
  check(reflection.correctIndices.isEmpty, 'MS01 B: geen antwoordindexen');
  check(reflection.explanation.isNotEmpty, 'MS01 B: voorbeeldargumenten');
  for (final answer in [
    '',
    'Een eigen antwoord dat geen voorbeeld kopieert.',
  ]) {
    var rejectedGrading = false;
    try {
      reflection.isCorrect(answer);
    } on StateError {
      rejectedGrading = true;
    }
    check(rejectedGrading, 'MS01 B: automatische beoordeling wordt geweigerd');
  }

  print('$checks beperkte model-/datacontroles geslaagd.');
  print(
    'Flutter-, opslag-, apparaat- en inhoudelijke beoordelingen staan apart.',
  );
}
