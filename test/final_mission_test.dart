import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:market_garden/app/app.dart';
import 'package:market_garden/app/router.dart';
import 'package:market_garden/data/routes.dart';
import 'package:market_garden/models/mission_model.dart';
import 'package:market_garden/models/progress_model.dart';
import 'package:market_garden/models/route_model.dart';
import 'package:market_garden/providers/providers.dart';
import 'package:market_garden/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<(StorageService, ProviderContainer)> launch(
    WidgetTester tester,
    ProgressState progress,
  ) async {
    tester.view.physicalSize = const Size(390, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    final storage = StorageService(await SharedPreferences.getInstance());
    await storage.saveProgress(progress);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [storageProvider.overrideWithValue(storage)],
        child: const MarketGardenApp(),
      ),
    );
    await tester.pumpAndSettle();
    final container = ProviderScope.containerOf(
      tester.element(find.byType(MarketGardenApp)),
    );
    container.read(routerProvider).go('/final');
    await tester.pumpAndSettle();
    return (storage, container);
  }

  // Alle missies afgerond, maar de laatste stop is NIET met GPS ontdekt (F02).
  ProgressState allDone(RouteModel route, {Set<String> skip = const {}}) {
    final done = route.allMissionIds.toSet().difference(skip);
    return ProgressState(
      routeId: route.id,
      mode: PlayMode.solo,
      safetyAccepted: true,
      discoveredLocationIds: route.locationIds
          .take(route.locationIds.length - 1)
          .toSet(),
      completedMissionIds: done,
      educationCompletedMissionIds: done,
      clueIds: {
        for (final id in route.missionLocationIds) ?route.missions[id]!.clueId,
      },
    );
  }

  testWidgets('final mission stays locked and names a missing mission', (
    tester,
  ) async {
    final route = routeById('route_b')!;
    await launch(tester, allDone(route, skip: {'oorlogsmonument_oosterbeek'}));
    expect(find.text('De eindmissie is nog vergrendeld.'), findsOneWidget);
    expect(
      find.textContaining(
        route.digitalMissions['oorlogsmonument_oosterbeek']!.title,
      ),
      findsOneWidget,
    );
  });

  for (final routeId in ['route_a', 'route_b']) {
    testWidgets('$routeId: final mission → completion screen', (tester) async {
      final route = routeById(routeId)!;
      final progress = allDone(route);
      expect(
        progress.discoveredLocationIds,
        isNot(contains(route.endLocationId)),
      );
      final (storage, container) = await launch(tester, progress);
      Future<void> tap(Finder f) async {
        await tester.ensureVisible(f);
        await tester.pumpAndSettle();
        await tester.tap(f);
        await tester.pumpAndSettle();
      }

      Future<void> solveOrdering(MissionTask t) async {
        for (var k = 0; k < t.items.length; k++) {
          while (true) {
            final sorted = [...t.items]
              ..sort(
                (a, b) => tester
                    .getTopLeft(find.text(a))
                    .dy
                    .compareTo(tester.getTopLeft(find.text(b)).dy),
              );
            if (sorted.indexOf(t.items[k]) == k) break;
            await tap(
              find.descendant(
                of: find.byKey(ValueKey('order-$k')),
                matching: find.byTooltip('Omhoog'),
              ),
            );
          }
        }
      }

      Future<void> solveMatching(MissionTask t) async {
        for (var i = 0; i < t.pairs.length; i++) {
          await tap(find.byType(DropdownButtonFormField<int>).at(i));
          await tap(find.text(t.pairs[i].right).last);
        }
      }

      final finalMission = route.finalMissionFor(
        progress.doneMissionIds(route),
      );
      expect(finalMission.designId, 'MS07');
      for (final t in finalMission.tasks) {
        switch (t.type) {
          case MissionType.ordering:
            await solveOrdering(t);
          case MissionType.matching:
            await solveMatching(t);
          case MissionType.reflection:
            await tap(find.text('Bekijk voorbeeldargumenten'));
            await tap(
              find.text(
                t == finalMission.tasks.last
                    ? 'Missie afronden'
                    : 'Volgende opdracht',
              ),
            );
            continue;
          case MissionType.textInput:
            await tester.enterText(
              find.byType(TextField),
              t.acceptedAnswers.first,
            );
            await tester.pumpAndSettle();
          default:
            for (final i in t.correctIndices) {
              await tap(find.text(t.options[i]));
            }
        }
        await tap(find.textContaining(RegExp('^Controleer')));
        expect(find.text('Nog niet helemaal.'), findsNothing, reason: t.id);
        await tap(
          find.text(
            t == finalMission.tasks.last
                ? 'Missie afronden'
                : 'Volgende opdracht',
          ),
        );
      }

      expect(find.text('MISSIE VOLTOOID'), findsOneWidget);
      expect(find.text('Onderwerpen uit afgeronde missies'), findsOneWidget);
      expect(find.text('Wat jullie hebben geleerd'), findsNothing);
      expect(
        find.text(
          'Een afgeronde missie registreert voortgang, geen aangetoonde '
          'beheersing van een leerdoel.',
        ),
        findsOneWidget,
      );
      expect(
        find.text(
          'Je hebt het verhaal van Operatie Market Garden gereconstrueerd.',
        ),
        findsOneWidget,
      );
      expect(find.text(finalMission.keyInsight), findsOneWidget);
      expect(storage.loadProgress().finalMissionCompleted, isTrue);
      expect(container.read(routerProvider).state.matchedLocation, '/complete');
    });
  }
}
