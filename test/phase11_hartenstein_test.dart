import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:market_garden/app/app.dart';
import 'package:market_garden/app/router.dart';
import 'package:market_garden/data/missions.dart';
import 'package:market_garden/data/routes.dart';
import 'package:market_garden/models/mission_model.dart';
import 'package:market_garden/models/progress_model.dart';
import 'package:market_garden/providers/providers.dart';
import 'package:market_garden/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('MS01 conceptdata en behoud van routes', () {
    test(
      'beide niveaus hebben concrete doelen en controleerbare broningangen',
      () {
        for (final mission in [
          missionsA['hartenstein']!,
          missionsB['hartenstein']!,
        ]) {
          expect(mission.designId, 'MS01');
          expect(mission.contentStatus, MissionContentStatus.concept);
          expect(mission.learningGoalIds, ['L10']);
          expect(mission.learningGoals, isNotEmpty);
          expect(
            mission.learningGoals.every((goal) => goal.trim().isNotEmpty),
            isTrue,
          );
          expect(mission.requirementIds, [
            'E01',
            'E02',
            'E03',
            'E04',
            'E05',
            'E08',
            'E17',
          ]);
          expect(mission.sources.map((source) => source.code), [
            'B001',
            'B006',
            'APP01',
          ]);
          for (final source in mission.sources) {
            expect(source.url, startsWith('https://'));
            expect(source.reviewNote, isNotEmpty);
          }
          expect(mission.observationInstruction, isNotEmpty);
          expect(mission.clueId, 'clue_distance');
        }
      },
    );

    test('de proefmissie activeert geen voorgestelde fysieke routes', () {
      expect(routeById('route_a')!.locationIds, [
        'hartenstein',
        'mortierput',
        'dreyeroord',
        'cemetery',
        'oude_kerk',
        'airborne_bridge',
        'john_frostbrug',
      ]);
      expect(routeById('route_b')!.locationIds, [
        'hartenstein',
        'mortierput',
        'dreyeroord',
        'cemetery',
        'oude_kerk',
        'drielse_veer',
        'airborne_bridge',
        'john_frostbrug',
      ]);
      expect(missionsA['hartenstein']!.id, 'm_hartenstein_a');
      expect(missionsB['hartenstein']!.id, 'm_hartenstein_b');
    });

    test(
      'A controleert alle opties en B weigert automatische tekstbeoordeling',
      () {
        final question = missionsA['hartenstein']!.tasks.single;
        expect(question.type, MissionType.multipleChoice);
        for (var i = 0; i < question.options.length; i++) {
          expect(question.isCorrect({i}), i == 1, reason: question.options[i]);
        }
        final reflection = missionsB['hartenstein']!.tasks.single;
        expect(reflection.type, MissionType.reflection);
        expect(reflection.isAutomaticallyAssessed, isFalse);
        expect(reflection.acceptedAnswers, isEmpty);
        expect(() => reflection.isCorrect(''), throwsStateError);
        expect(
          () => reflection.isCorrect('Een eigen uitleg.'),
          throwsStateError,
        );
      },
    );
  });

  for (final answer in [
    '',
    'Mijn eigen reflectie zonder een voorbeeld te kopiëren.',
  ]) {
    testWidgets(
      'MS01 B: ${answer.isEmpty ? 'lege' : 'vrije'} reflectie, voortgang en herladen',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        final route = routeById('route_b')!;
        final task = route.missions['hartenstein']!.tasks.single;
        SharedPreferences.setMockInitialValues({});
        final storage = StorageService(await SharedPreferences.getInstance());
        await storage.saveProgress(
          ProgressState(
            routeId: route.id,
            mode: PlayMode.solo,
            safetyAccepted: true,
            discoveredLocationIds: const {'hartenstein'},
            reduceMotion: true,
          ),
        );

        Widget app() => ProviderScope(
          overrides: [storageProvider.overrideWithValue(storage)],
          child: const MarketGardenApp(),
        );

        await tester.pumpWidget(app());
        await tester.pumpAndSettle();
        var container = ProviderScope.containerOf(
          tester.element(find.byType(MarketGardenApp)),
        );
        container.read(routerProvider).go('/mission/hartenstein');
        await tester.pumpAndSettle();

        Future<void> tap(String text) async {
          final finder = find.text(text).last;
          await tester.ensureVisible(finder);
          await tester.pumpAndSettle();
          await tester.tap(finder);
          await tester.pumpAndSettle();
        }

        await tap('Bronnen');
        final firstSource = route.missions['hartenstein']!.sources.first;
        expect(
          find.text('${firstSource.code} · ${firstSource.title}'),
          findsOneWidget,
        );
        expect(find.text(firstSource.reviewNote!), findsWidgets);
        Navigator.of(tester.element(find.text('Bronnen').last)).pop();
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text(task.prompt));
        expect(find.text(task.prompt), findsOneWidget);
        expect(find.text('Controleer antwoord'), findsNothing);
        if (answer.isNotEmpty) {
          await tester.ensureVisible(find.byType(TextField));
          await tester.enterText(find.byType(TextField), answer);
          await tester.pumpAndSettle();
        }
        await tap('Bekijk voorbeeldargumenten');
        expect(find.text(task.explanation), findsOneWidget);
        expect(find.text('Goed gezien!'), findsNothing);
        expect(find.text('Klopt.'), findsNothing);
        expect(find.text('Nog niet helemaal.'), findsNothing);
        expect(storage.loadProgress().completedMissionIds, isEmpty);
        await tap('Missie afronden');
        await tap('Verder');

        final saved = storage.loadProgress();
        expect(saved.completedMissionIds, contains('hartenstein'));
        expect(saved.clueIds, contains('clue_distance'));
        expect(saved.statusOf('mortierput', route), LocationStatus.available);
        if (answer.isNotEmpty) {
          expect(jsonEncode(saved.toJson()), isNot(contains(answer)));
        }

        // Recreate the widget tree/provider state, retaining only local storage.
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pumpAndSettle();
        await tester.pumpWidget(app());
        await tester.pumpAndSettle();
        container = ProviderScope.containerOf(
          tester.element(find.byType(MarketGardenApp)),
        );
        final restored = container.read(progressProvider);
        expect(restored.routeId, 'route_b');
        expect(
          restored.statusOf('hartenstein', route),
          LocationStatus.completed,
        );
        expect(
          restored.statusOf('mortierput', route),
          LocationStatus.available,
        );
        expect(restored.clueIds, contains('clue_distance'));
      },
    );
  }
}
