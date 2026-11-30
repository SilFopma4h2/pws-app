import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:market_garden/app/router.dart';
import 'package:market_garden/models/progress_model.dart';
import 'package:market_garden/providers/providers.dart';
import 'package:market_garden/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

// E06/E09/E12/E15/E16/E20: geen apparaat- of releasebewijs.
void main() {
  Future<SharedPreferences> preferences(Map<String, Object> values) async {
    SharedPreferences.setMockInitialValues(values);
    return SharedPreferences.getInstance();
  }

  group('Behoudende V2-opslag', () {
    test(
      'V1 blijft bewaard en wordt niet als nieuwe inhoudsafronding gelezen',
      () async {
        final legacy = jsonEncode({
          'routeId': 'route_a',
          'completedMissionIds': ['hartenstein'],
          'clueIds': ['clue_distance'],
          'finalMissionCompleted': true,
          'safetyAccepted': true,
        });
        final prefs = await preferences({
          'storageVersion': 1,
          'progress': legacy,
        });
        final service = StorageService(prefs);
        final imported = service.loadProgress();
        expect(imported.routeId, 'route_a');
        expect(imported.completedMissionIds, contains('hartenstein'));
        expect(imported.educationCompletedMissionIds, isEmpty);
        expect(imported.finalMissionCompleted, isFalse);
        expect(imported.legacyFinalMissionCompleted, isTrue);
        await service.saveProgress(imported);
        expect(prefs.getString('progress'), legacy);
        expect(prefs.getInt('storageVersion'), 1);
        final current = jsonDecode(prefs.getString('progress_v2')!) as Map;
        expect(current['schemaVersion'], 2);
        expect(service.loadProgress().toJson(), imported.toJson());
      },
    );

    test('V2 is leidend zonder de V1-kopie te veranderen', () async {
      final prefs = await preferences({
        'storageVersion': 1,
        'progress': '{"routeId":"route_a"}',
        'progress_v2': jsonEncode({
          'schemaVersion': 2,
          'progress': {'schemaVersion': 2, 'routeId': 'route_b'},
        }),
      });
      final service = StorageService(prefs);
      expect(service.loadProgress().routeId, 'route_b');
      expect(prefs.getString('progress'), '{"routeId":"route_a"}');
    });

    test(
      'corrupte V2 gebruikt V1 en bewaart herstelkopie vóór nieuwe save',
      () async {
        const corrupt = 'onleesbare v2-data';
        final prefs = await preferences({
          'storageVersion': 1,
          'progress': '{"routeId":"route_a"}',
          'progress_v2': corrupt,
        });
        final service = StorageService(prefs);
        expect(service.loadProgress().routeId, 'route_a');
        expect(service.loadWarning, isNotNull);
        await service.saveProgress(const ProgressState(routeId: 'route_b'));
        expect(prefs.getString('progress_v2_recovery_backup'), corrupt);
        expect(prefs.getString('progress'), '{"routeId":"route_a"}');
        expect(service.loadProgress().routeId, 'route_b');
      },
    );

    test('een onbekend nieuwer schema wordt niet overschreven', () async {
      final future = jsonEncode({
        'schemaVersion': 99,
        'progress': {'routeId': 'route_b'},
      });
      final prefs = await preferences({'progress_v2': future});
      final service = StorageService(prefs);
      service.loadProgress();
      expect(service.loadWarning, isNotNull);
      await expectLater(
        service.saveProgress(const ProgressState(routeId: 'route_a')),
        throwsStateError,
      );
      expect(prefs.getString('progress_v2'), future);
    });

    test('expliciete reset wist alleen bekende voortgangssleutels', () async {
      final prefs = await preferences({
        'storageVersion': 1,
        'progress': '{}',
        'progress_v2': '{}',
        'progress_v2_recovery_backup': 'herstel',
        'ander_gegeven': 42,
      });
      await StorageService(prefs).clear();
      expect(prefs.get('progress'), isNull);
      expect(prefs.get('storageVersion'), isNull);
      expect(prefs.get('progress_v2'), isNull);
      expect(prefs.get('progress_v2_recovery_backup'), isNull);
      expect(prefs.getInt('ander_gegeven'), 42);
    });
  });

  group('Seriële mutaties en zichtbare fouten', () {
    test('snelle mutaties schrijven snapshots op volgorde', () async {
      final storage = _ControlledStorage(await preferences({}));
      final container = ProviderContainer(
        overrides: [storageProvider.overrideWithValue(storage)],
      );
      addTearDown(container.dispose);
      final notifier = container.read(progressProvider.notifier);
      final first = notifier.setMode(PlayMode.group);
      final second = notifier.selectRoute('route_a');
      expect(container.read(persistenceStatusProvider).pendingWrites, 2);
      await Future<void>.delayed(Duration.zero);
      expect(storage.snapshots, hasLength(1));
      expect(storage.snapshots.first.routeId, isNull);
      storage.gates.first.complete();
      expect(await first, isTrue);
      await Future<void>.delayed(Duration.zero);
      expect(storage.snapshots, hasLength(2));
      expect(storage.snapshots.last.routeId, 'route_a');
      storage.gates.last.complete();
      expect(await second, isTrue);
      final status = container.read(persistenceStatusProvider);
      expect(status.pendingWrites, 0);
      expect(status.hasUnsavedChanges, isFalse);
      expect(status.errorMessage, isNull);
    });

    test('mislukte opslag blijft zichtbaar en retry kan herstellen', () async {
      final storage = _FailFirstStorage(await preferences({}));
      final container = ProviderContainer(
        overrides: [storageProvider.overrideWithValue(storage)],
      );
      addTearDown(container.dispose);
      final notifier = container.read(progressProvider.notifier);
      expect(await notifier.setMode(PlayMode.group), isFalse);
      expect(container.read(progressProvider).mode, PlayMode.group);
      expect(
        container.read(persistenceStatusProvider).hasUnsavedChanges,
        isTrue,
      );
      expect(container.read(persistenceStatusProvider).errorMessage, isNotNull);
      expect(await notifier.retrySave(), isTrue);
      expect(
        container.read(persistenceStatusProvider).hasUnsavedChanges,
        isFalse,
      );
      expect(container.read(persistenceStatusProvider).errorMessage, isNull);
      expect(storage.loadProgress().mode, PlayMode.group);
    });

    test(
      'alternatieve opening en afronding verzinnen geen GPS-bezoek',
      () async {
        final storage = StorageService(await preferences({}));
        final container = ProviderContainer(
          overrides: [storageProvider.overrideWithValue(storage)],
        );
        addTearDown(container.dispose);
        final notifier = container.read(progressProvider.notifier);
        expect(
          await notifier.discoverLocation('hartenstein', alternative: true),
          isTrue,
        );
        expect(await notifier.completeMission('hartenstein', null), isTrue);
        final restored = storage.loadProgress();
        expect(restored.alternativeLocationIds, contains('hartenstein'));
        expect(restored.discoveredLocationIds, isNot(contains('hartenstein')));
        expect(restored.educationCompletedMissionIds, contains('hartenstein'));
      },
    );
  });

  group('Centrale toegang en directe links', () {
    String? redirect(
      String path, {
      bool safety = true,
      bool route = true,
      bool finalDone = false,
      bool developer = false,
    }) => routeAccessRedirect(
      path: path,
      safetyAccepted: safety,
      hasRoute: route,
      finalMissionCompleted: finalDone,
      developerToolsAllowed: developer,
    );

    test('fysieke en routefuncties vereisen eerst veiligheidsbevestiging', () {
      for (final path in [
        '/routes',
        '/route',
        '/map',
        '/book',
        '/location/hartenstein',
        '/mission/hartenstein',
        '/final',
        '/quiz/pre',
        '/complete',
      ]) {
        expect(redirect(path, safety: false), '/safety', reason: path);
      }
    });

    test('onboarding en routekeuze veroorzaken geen redirectlus', () {
      for (final path in ['/', '/safety', '/intro', '/mode', '/settings']) {
        expect(
          redirect(path, safety: false, route: false),
          isNull,
          reason: path,
        );
      }
      expect(redirect('/routes', route: false), isNull);
      expect(redirect('/map', route: false), '/routes');
      expect(redirect('/quiz/pre'), isNull);
    });

    test('eindquiz en afrondscherm vereisen actuele eindafronding', () {
      expect(redirect('/quiz/post'), '/final');
      expect(redirect('/complete'), '/final');
      expect(redirect('/quiz/post', finalDone: true), isNull);
      expect(redirect('/complete', finalDone: true), isNull);
      expect(redirect('/quiz/onbekend'), '/route');
    });

    test('directe ontwikkellink volgt dezelfde toegangsgrens', () {
      expect(redirect('/developer'), '/settings');
      expect(redirect('/developer', developer: true), isNull);
    });
  });
}

class _ControlledStorage extends StorageService {
  _ControlledStorage(SharedPreferences prefs) : super(prefs);

  final snapshots = <ProgressState>[];
  final gates = <Completer<void>>[];

  @override
  Future<void> saveProgress(ProgressState state) {
    snapshots.add(state);
    final gate = Completer<void>();
    gates.add(gate);
    return gate.future;
  }
}

class _FailFirstStorage extends StorageService {
  _FailFirstStorage(SharedPreferences prefs) : super(prefs);

  bool first = true;

  @override
  Future<void> saveProgress(ProgressState state) {
    if (first) {
      first = false;
      return Future<void>.error(StateError('Bewuste testfout'));
    }
    return super.saveProgress(state);
  }
}
