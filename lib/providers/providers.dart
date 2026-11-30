import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_config.dart';
import '../data/routes.dart';
import '../models/progress_model.dart';
import '../models/quiz_model.dart';
import '../models/route_model.dart';
import '../services/gps_service.dart';
import '../services/navigation_service.dart';
import '../services/storage_service.dart';

/// Overridden in main() with the real instance.
final storageProvider = Provider<StorageService>(
  (ref) => throw UnimplementedError('storageProvider must be overridden'),
);

final gpsServiceProvider = Provider((ref) => const GpsService());
final navigationServiceProvider = Provider((ref) => const NavigationService());

/// Zichtbare opslagstatus; procesvoortgang is geen gemeten leerprestatie.
class PersistenceStatus {
  const PersistenceStatus({
    this.pendingWrites = 0,
    this.errorMessage,
    this.hasUnsavedChanges = false,
  });

  final int pendingWrites;
  final String? errorMessage;
  final bool hasUnsavedChanges;
  bool get isSaving => pendingWrites > 0;
}

class PersistenceStatusNotifier extends Notifier<PersistenceStatus> {
  bool _disposed = false;

  @override
  PersistenceStatus build() {
    ref.onDispose(() => _disposed = true);
    final storage = ref.read(storageProvider);
    if (!storage.hasLoadedProgress) storage.loadProgress();
    return PersistenceStatus(errorMessage: storage.loadWarning);
  }

  void beginWrite() {
    if (_disposed) return;
    state = PersistenceStatus(
      pendingWrites: state.pendingWrites + 1,
      errorMessage: state.errorMessage,
      hasUnsavedChanges: true,
    );
  }

  void finishWrite({required bool hasUnsavedChanges, String? errorMessage}) {
    if (_disposed) return;
    state = PersistenceStatus(
      pendingWrites: state.pendingWrites > 0 ? state.pendingWrites - 1 : 0,
      errorMessage: hasUnsavedChanges
          ? errorMessage ?? state.errorMessage
          : null,
      hasUnsavedChanges: hasUnsavedChanges,
    );
  }
}

final persistenceStatusProvider =
    NotifierProvider<PersistenceStatusNotifier, PersistenceStatus>(
      PersistenceStatusNotifier.new,
    );

/// Mutaties blijven direct zichtbaar; kritieke schermen wachten op true.
/// Schrijven gebeurt op volgorde en een fout wordt niet stilzwijgend genegeerd.
class ProgressNotifier extends Notifier<ProgressState> {
  Future<void> _saveQueue = Future<void>.value();
  int _revision = 0;

  @override
  ProgressState build() => ref.read(storageProvider).loadProgress();

  Future<bool> _set(ProgressState next, {bool clearFirst = false}) {
    state = next;
    final revision = ++_revision;
    final status = ref.read(persistenceStatusProvider.notifier);
    final storage = ref.read(storageProvider);
    status.beginWrite();
    final result = _saveQueue.then((_) async {
      try {
        if (clearFirst) await storage.clear();
        await storage.saveProgress(next);
        status.finishWrite(hasUnsavedChanges: revision != _revision);
        return true;
      } catch (_) {
        status.finishWrite(
          hasUnsavedChanges: true,
          errorMessage:
              'Voortgang kon niet worden opgeslagen. Probeer opnieuw en '
              'sluit de app nog niet.',
        );
        return false;
      }
    });
    _saveQueue = result.then<void>((_) {});
    return result;
  }

  Future<bool> acceptSafety() => _set(state.copyWith(safetyAccepted: true));
  Future<bool> setMode(PlayMode mode) => _set(state.copyWith(mode: mode));
  Future<bool> retrySave() => _set(state);

  /// A different route starts from scratch: routes share location ids.
  Future<bool> selectRoute(String routeId) => _set(
    routeId == state.routeId
        ? state
        : ProgressState(
            routeId: routeId,
            mode: state.mode,
            safetyAccepted: state.safetyAccepted,
            reduceMotion: state.reduceMotion,
            devModeUnlocked: state.devModeUnlocked,
          ),
  );
  Future<bool> setReduceMotion(bool v) => _set(state.copyWith(reduceMotion: v));
  Future<bool> unlockDevMode() {
    if (!AppConfig.developerToolsAllowed) return Future.value(false);
    return _set(state.copyWith(devModeUnlocked: true));
  }

  Future<bool> discoverLocation(String id, {bool alternative = false}) => _set(
    alternative
        ? state.copyWith(
            alternativeLocationIds: {...state.alternativeLocationIds, id},
          )
        : state.copyWith(
            discoveredLocationIds: {...state.discoveredLocationIds, id},
          ),
  );

  Future<bool> completeMission(String locationId, String? clueId) => _set(
    state.copyWith(
      completedMissionIds: {...state.completedMissionIds, locationId},
      educationCompletedMissionIds: {
        ...state.educationCompletedMissionIds,
        locationId,
      },
      clueIds: {...state.clueIds, ?clueId},
    ),
  );

  /// Developer Mode: make a location fully open again.
  Future<bool> reopenMission(String locationId, String? clueId) => _set(
    state.copyWith(
      completedMissionIds: {...state.completedMissionIds}..remove(locationId),
      educationCompletedMissionIds: {...state.educationCompletedMissionIds}
        ..remove(locationId),
      clueIds: {...state.clueIds}..remove(clueId),
    ),
  );

  Future<bool> lockLocation(String locationId) => _set(
    state.copyWith(
      discoveredLocationIds: {...state.discoveredLocationIds}
        ..remove(locationId),
      alternativeLocationIds: {...state.alternativeLocationIds}
        ..remove(locationId),
    ),
  );

  Future<bool> completeFinalMission() =>
      _set(state.copyWith(finalMissionCompleted: true));

  Future<bool> setFinalMissionCompleted(bool v) =>
      _set(state.copyWith(finalMissionCompleted: v));

  /// The first result counts; retakes must not overwrite research data.
  Future<bool> saveQuiz(QuizResult result) {
    final isPre = result.quizId == 'pre';
    if (result.quizId != 'pre' && result.quizId != 'post') {
      return Future.value(false);
    }
    if ((isPre ? state.preQuiz : state.postQuiz) != null) return retrySave();
    return _set(
      isPre
          ? state.copyWith(preQuiz: result)
          : state.copyWith(postQuiz: result),
    );
  }

  Future<bool> clearQuiz(String quizId) => _set(
    quizId == 'pre'
        ? state.copyWith(clearPreQuiz: true)
        : state.copyWith(clearPostQuiz: true),
  );

  /// Developer Mode: replace everything at once.
  Future<bool> replace(ProgressState next) => _set(next);

  Future<bool> reset() async {
    final saved = await _set(
      ProgressState(reduceMotion: state.reduceMotion),
      clearFirst: true,
    );
    if (saved) {
      ref.read(simulatedPositionProvider.notifier).set(null);
      ref.read(lastFixProvider.notifier).set(null);
    }
    return saved;
  }
}

final progressProvider = NotifierProvider<ProgressNotifier, ProgressState>(
  ProgressNotifier.new,
);

final selectedRouteProvider = Provider<RouteModel?>(
  (ref) => routeById(ref.watch(progressProvider.select((p) => p.routeId))),
);

final devModeProvider = Provider<bool>(
  (ref) =>
      AppConfig.developerToolsAllowed &&
      (AppConfig.developerMode ||
          ref.watch(progressProvider.select((p) => p.devModeUnlocked))),
);

/// Simulated GPS position from Developer Mode (not persisted).
class SimulatedPositionNotifier extends Notifier<SimulatedPosition?> {
  @override
  SimulatedPosition? build() => null;
  void set(SimulatedPosition? p) => state = p;
}

final simulatedPositionProvider =
    NotifierProvider<SimulatedPositionNotifier, SimulatedPosition?>(
      SimulatedPositionNotifier.new,
    );

/// Last known position, only set when the user pressed a GPS button.
class LastFixNotifier extends Notifier<Fix?> {
  @override
  Fix? build() => null;
  void set(Fix? f) => state = f;
}

final lastFixProvider = NotifierProvider<LastFixNotifier, Fix?>(
  LastFixNotifier.new,
);

/// Small helper for je/jullie texts.
String byMode(ProgressState p, String solo, String group) =>
    p.isGroup ? group : solo;
