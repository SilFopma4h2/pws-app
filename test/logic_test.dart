import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:market_garden/config/app_config.dart';
import 'package:market_garden/data/clues.dart';
import 'package:market_garden/data/locations.dart';
import 'package:market_garden/data/routes.dart';
import 'package:market_garden/models/mission_model.dart';
import 'package:market_garden/models/progress_model.dart';
import 'package:market_garden/models/quiz_model.dart';
import 'package:market_garden/providers/providers.dart';
import 'package:market_garden/services/gps_service.dart';
import 'package:market_garden/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('GPS tolerance', () {
    GpsOutcome eval(double d, double acc) =>
        GpsService.evaluate(distance: d, accuracy: acc, radius: 75);

    test(
      'inside radius passes',
      () => expect(eval(40, 10), GpsOutcome.success),
    );
    test(
      'just outside radius passes thanks to accuracy bonus',
      () => expect(eval(95, 25), GpsOutcome.success),
    );
    test('bonus is capped', () => expect(eval(120, 60), GpsOutcome.tooFar));
    test('far away is too far', () => expect(eval(240, 10), GpsOutcome.tooFar));
    test(
      'very inaccurate fix is rejected',
      () => expect(eval(150, 300), GpsOutcome.poorAccuracy),
    );
    test(
      'inaccurate but clearly inside still passes',
      () => expect(eval(0, 75), GpsOutcome.success),
    );

    test('real distance Hartenstein -> John Frostbrug is ~5.4 km', () {
      final h = locations['hartenstein']!;
      final fix = Fix(h.latitude, h.longitude, 5);
      final d = GpsService.distanceTo(fix, locations['john_frostbrug']!);
      expect(d, inInclusiveRange(5000, 6000));
    });

    test('message mentions rounded distance', () {
      final msg = GpsService.message(
        const GpsCheckResult(GpsOutcome.tooFar, distanceMeters: 238),
        group: true,
      );
      expect(msg, contains('240 meter'));
      expect(msg, startsWith('Jullie'));
    });
  });

  group('Route progress', () {
    final route = routeById('route_a')!;

    test('first location is available, rest locked', () {
      const p = ProgressState();
      expect(p.statusOf(route.locationIds[0], route), LocationStatus.available);
      expect(p.statusOf(route.locationIds[1], route), LocationStatus.locked);
      expect(p.statusOf(route.endLocationId, route), LocationStatus.locked);
      expect(p.currentLocationId(route), route.locationIds[0]);
    });

    test('unlockAll opens every location and the final mission', () {
      AppConfig.unlockAll = true;
      addTearDown(() => AppConfig.unlockAll = false);
      for (final r in routes) {
        const p = ProgressState();
        for (final id in r.locationIds) {
          expect(p.statusOf(id, r), LocationStatus.discovered);
        }
        expect(p.finalMissionAvailable(r), isTrue);
        expect(
          r.finalMissionFor({}).tasks.length,
          r.finalMissionFor(r.allMissionIds.toSet()).tasks.length,
        );
      }
    });

    test('completing a mission unlocks the next location', () {
      final p = ProgressState(
        discoveredLocationIds: {route.locationIds[0]},
        completedMissionIds: {route.locationIds[0]},
        educationCompletedMissionIds: {route.locationIds[0]},
      );
      expect(p.statusOf(route.locationIds[0], route), LocationStatus.completed);
      expect(p.statusOf(route.locationIds[1], route), LocationStatus.available);
      // MS01 telt alleen via de onderwijsafronding, niet via oude voortgang.
      final legacyOnly = p.copyWith(educationCompletedMissionIds: {});
      expect(
        legacyOnly.statusOf(route.locationIds[1], route),
        LocationStatus.locked,
      );
      expect(p.currentLocationId(route), route.locationIds[1]);
    });

    test('final requires current educational missions, not last-point GPS', () {
      final almost = ProgressState(
        completedMissionIds: route.missionLocationIds.toSet(),
        educationCompletedMissionIds: route.requiredIdsForFinal.skip(1).toSet(),
      );
      expect(almost.finalMissionAvailable(route), isFalse);
      final all = ProgressState(
        completedMissionIds: route.missionLocationIds.toSet(),
        educationCompletedMissionIds: route.requiredIdsForFinal.toSet(),
      );
      // No GPS discovery of any stop is needed for the digital final.
      expect(all.discoveredLocationIds, isEmpty);
      expect(all.finalMissionAvailable(route), isTrue);
      expect(all.currentLocationId(route), isNull);
    });

    test('legacy completion does not prove current educational work', () {
      final p = ProgressState(
        completedMissionIds: route.missionLocationIds.toSet(),
      );
      expect(p.finalMissionAvailable(route), isFalse);
    });

    test('JSON round trip keeps everything', () {
      final p = ProgressState(
        routeId: 'route_b',
        mode: PlayMode.group,
        safetyAccepted: true,
        discoveredLocationIds: const {'hartenstein'},
        completedMissionIds: const {'hartenstein'},
        educationCompletedMissionIds: const {'hartenstein'},
        alternativeLocationIds: const {'oude_kerk'},
        clueIds: const {'clue_distance'},
        preQuiz: QuizResult(
          quizId: 'pre',
          answers: const {'q_goal': 0},
          completedAt: DateTime(2026, 9, 17),
        ),
        finalMissionCompleted: true,
        reduceMotion: true,
      );
      final back = ProgressState.fromJson(p.toJson());
      expect(back.toJson(), p.toJson());
    });
  });

  group('Storage', () {
    test('saves and loads progress', () async {
      SharedPreferences.setMockInitialValues({});
      final s = StorageService(await SharedPreferences.getInstance());
      await s.saveProgress(const ProgressState(routeId: 'route_a'));
      expect(s.loadProgress().routeId, 'route_a');
      await s.clear();
      expect(s.loadProgress().routeId, isNull);
    });

    test(
      'v1 storage is retained without claiming current final completion',
      () async {
        SharedPreferences.setMockInitialValues({
          'storageVersion': 1,
          'progress':
              '{"routeId":"route_a","completedMissionIds":["hartenstein"],'
              '"finalMissionCompleted":true}',
        });
        final s = StorageService(await SharedPreferences.getInstance());
        final loaded = s.loadProgress();
        expect(loaded.routeId, 'route_a');
        expect(loaded.completedMissionIds, contains('hartenstein'));
        expect(loaded.educationCompletedMissionIds, isEmpty);
        expect(loaded.finalMissionCompleted, isFalse);
        expect(loaded.legacyFinalMissionCompleted, isTrue);
      },
    );

    test('corrupt data does not crash', () async {
      SharedPreferences.setMockInitialValues({
        'storageVersion': AppConfig.storageVersion,
        'progress': 'not json',
      });
      final s = StorageService(await SharedPreferences.getInstance());
      expect(s.loadProgress().routeId, isNull);
    });
  });

  group('Progress notifier', () {
    Future<ProviderContainer> container() async {
      SharedPreferences.setMockInitialValues({});
      final s = StorageService(await SharedPreferences.getInstance());
      return ProviderContainer(
        overrides: [storageProvider.overrideWithValue(s)],
      );
    }

    test('switching route starts fresh but keeps settings', () async {
      final c = await container();
      final n = c.read(progressProvider.notifier);
      n.setMode(PlayMode.group);
      n.selectRoute('route_a');
      n.completeMission('hartenstein', 'clue_distance');
      n.selectRoute('route_a');
      expect(c.read(progressProvider).completedMissionIds, isNotEmpty);
      n.selectRoute('route_b');
      final p = c.read(progressProvider);
      expect(p.routeId, 'route_b');
      expect(p.completedMissionIds, isEmpty);
      expect(p.clueIds, isEmpty);
      expect(p.mode, PlayMode.group);
    });

    test('first quiz result is kept', () async {
      final c = await container();
      final n = c.read(progressProvider.notifier);
      QuizResult r(int a) => QuizResult(
        quizId: 'post',
        answers: {'q': a},
        completedAt: DateTime(2026, 9, 17),
      );
      n.saveQuiz(r(1));
      n.saveQuiz(r(2));
      expect(c.read(progressProvider).postQuiz!.answers['q'], 1);
    });

    test('stored developer unlock cannot bypass the build boundary', () async {
      SharedPreferences.setMockInitialValues({});
      final storage = StorageService(await SharedPreferences.getInstance());
      await storage.saveProgress(const ProgressState(devModeUnlocked: true));
      final c = ProviderContainer(
        overrides: [storageProvider.overrideWithValue(storage)],
      );
      addTearDown(c.dispose);
      expect(c.read(progressProvider).devModeUnlocked, isTrue);
      expect(c.read(devModeProvider), AppConfig.developerToolsAllowed);
    });

    test('unlocking developer tools follows the build boundary', () async {
      final c = await container();
      addTearDown(c.dispose);
      c.read(progressProvider.notifier).unlockDevMode();
      expect(
        c.read(progressProvider).devModeUnlocked,
        AppConfig.developerToolsAllowed,
      );
      expect(c.read(devModeProvider), AppConfig.developerToolsAllowed);
    });
  });

  group('Answer checking', () {
    test('ordering', () {
      const t = MissionTask(
        id: 'o',
        type: MissionType.ordering,
        prompt: '',
        items: ['a', 'b', 'c'],
      );
      expect(t.isCorrect([0, 1, 2]), isTrue);
      expect(t.isCorrect([1, 0, 2]), isFalse);
    });

    test('matching', () {
      const t = MissionTask(
        id: 'm',
        type: MissionType.matching,
        prompt: '',
        pairs: [MatchPair('a', '1'), MatchPair('b', '2')],
      );
      expect(t.isCorrect({0: 0, 1: 1}), isTrue);
      expect(t.isCorrect({0: 1, 1: 0}), isFalse);
      expect(t.isCorrect({0: 0}), isFalse);
      expect(t.isCorrect({-1: -1, 99: 99}), isFalse);
    });

    test('text input ignores case, spaces and accents', () {
      const t = MissionTask(
        id: 'text_normalization_fixture',
        type: MissionType.textInput,
        prompt: '',
        acceptedAnswers: ['Rijn', 'Nederrijn', 'café'],
      );
      expect(t.isCorrect('  RIJN '), isTrue);
      expect(t.isCorrect('neder rijn'), isTrue);
      expect(t.isCorrect(' CAFE '), isTrue);
      expect(t.isCorrect('café'), isTrue);
      expect(t.isCorrect('Maas'), isFalse);
    });

    test('map question accepts any one correct point', () {
      const t = MissionTask(
        id: 'mq',
        type: MissionType.mapQuestion,
        prompt: '',
        options: ['A', 'B', 'C'],
        correctIndices: {0, 1},
      );
      expect(t.isCorrect({0}), isTrue);
      expect(t.isCorrect({1}), isTrue);
      expect(t.isCorrect({2}), isFalse);
    });

    test('multi select needs exactly the right set', () {
      const t = MissionTask(
        id: 'multi_select_fixture',
        type: MissionType.informationCombination,
        prompt: '',
        options: ['a', 'b', 'c'],
        correctIndices: {0, 1},
      );
      expect(t.isCorrect({0, 1}), isTrue);
      expect(t.isCorrect({0}), isFalse);
      expect(t.isCorrect({0, 1, 2}), isFalse);
    });
  });

  group('Content integrity', () {
    test('all physical routes retain dossiers and real mission references', () {
      for (final r in routes) {
        for (final id in r.locationIds) {
          expect(locations[id], isNotNull, reason: '${r.id}: $id');
          expect(r.texts[id], isNotNull, reason: '${r.id}: text for $id');
        }
        for (final id in r.missionLocationIds) {
          expect(r.missions[id], isNotNull, reason: '${r.id}: mission for $id');
        }
        expect(r.missionLocationIds, r.locationIds, reason: r.id);
      }
    });

    test('every mission of a route is reachable on that route', () {
      for (final r in routes) {
        for (final id in r.missions.keys) {
          expect(r.locationIds, contains(id), reason: '${r.id}: $id');
        }
        for (final id in r.digitalMissions.keys) {
          expect(r.missionById(id), isNotNull, reason: '${r.id}: digital $id');
        }
      }
    });

    test('matching answers are not already in sorted order', () {
      for (final r in routes) {
        for (final m in [
          ...r.missions.values,
          ...r.digitalMissions.values,
          r.finalMission,
        ]) {
          for (final t in m.tasks.where(
            (t) => t.type == MissionType.matching,
          )) {
            final sorted = List.generate(t.pairs.length, (i) => i)
              ..sort((a, b) => t.pairs[a].right.compareTo(t.pairs[b].right));
            expect(
              sorted,
              isNot(List.generate(t.pairs.length, (i) => i)),
              reason: '${m.id}/${t.id}',
            );
          }
        }
      }
    });

    test('all eight locations exist', () {
      expect(locations.length, greaterThanOrEqualTo(8));
    });

    test('every quiz question is answerable', () {
      for (final r in routes) {
        for (final q in [...r.preQuiz.questions, ...r.postQuiz.questions]) {
          expect(
            q.correctIndex,
            inInclusiveRange(0, q.options.length - 1),
            reason: q.id,
          );
        }
      }
    });

    test('every task is answerable', () {
      for (final m in [
        for (final r in routes) ...[
          ...r.missions.values,
          ...r.digitalMissions.values,
          r.finalMission,
        ],
      ]) {
        expect(
          m.clueId == null || clues.containsKey(m.clueId),
          isTrue,
          reason: m.id,
        );
        for (final t in m.tasks) {
          final reason = '${m.id}/${t.id}';
          switch (t.type) {
            case MissionType.reflection:
              expect(t.isAutomaticallyAssessed, isFalse, reason: reason);
              expect(t.acceptedAnswers, isEmpty, reason: reason);
              expect(t.correctIndices, isEmpty, reason: reason);
              expect(t.explanation, isNotEmpty, reason: reason);
            case MissionType.ordering:
              expect(t.items.length, greaterThan(1), reason: reason);
            case MissionType.matching:
              expect(t.pairs.length, greaterThan(1), reason: reason);
            case MissionType.textInput:
              expect(t.acceptedAnswers, isNotEmpty, reason: reason);
            case MissionType.mapQuestion:
              expect(t.mapPoints.length, t.options.length, reason: reason);
              continue choice;
            choice:
            case MissionType.multipleChoice:
            case MissionType.trueFalse:
            case MissionType.imageObservation:
            case MissionType.informationCombination:
              expect(t.correctIndices, isNotEmpty, reason: reason);
              expect(
                t.correctIndices.every((i) => i >= 0 && i < t.options.length),
                isTrue,
                reason: reason,
              );
          }
        }
      }
    });
  });
}
