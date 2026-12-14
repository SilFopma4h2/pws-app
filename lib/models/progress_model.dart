import '../config/app_config.dart';
import 'quiz_model.dart';
import 'route_model.dart';

enum PlayMode { solo, group }

enum LocationStatus {
  /// Previous location not finished yet.
  locked,

  /// Next destination: visible as preview, needs GPS check.
  available,

  /// GPS check passed, mission can be done.
  discovered,

  completed,
}

/// All persisted progress. Immutable; the ProgressNotifier swaps it out.
class ProgressState {
  const ProgressState({
    this.routeId,
    this.mode,
    this.safetyAccepted = false,
    this.discoveredLocationIds = const {},
    this.completedMissionIds = const {},
    this.clueIds = const {},
    this.preQuiz,
    this.postQuiz,
    this.finalMissionCompleted = false,
    this.reduceMotion = false,
    this.devModeUnlocked = false,
    this.educationCompletedMissionIds = const {},
    this.alternativeLocationIds = const {},
    this.legacyFinalMissionCompleted = false,
  });

  final String? routeId;
  final PlayMode? mode;
  final bool safetyAccepted;
  final Set<String> discoveredLocationIds;

  /// Location ids whose mission is finished.
  final Set<String> completedMissionIds;
  final Set<String> clueIds;
  final QuizResult? preQuiz;
  final QuizResult? postQuiz;
  final bool finalMissionCompleted;
  final bool reduceMotion;
  final bool devModeUnlocked;
  final Set<String> educationCompletedMissionIds;
  final Set<String> alternativeLocationIds;
  final bool legacyFinalMissionCompleted;

  bool get isGroup => mode == PlayMode.group;

  bool isMissionDone(String id, RouteModel route) =>
      route.missionById(id)?.designId == null
      ? completedMissionIds.contains(id)
      : educationCompletedMissionIds.contains(id);

  bool allMissionsDone(RouteModel route) =>
      route.requiredIdsForFinal.isNotEmpty &&
      route.requiredIdsForFinal.every(
        (id) => route.missionById(id) != null && isMissionDone(id, route),
      );

  bool finalMissionAvailable(RouteModel route) =>
      AppConfig.unlockAll || allMissionsDone(route);

  List<String> missingForFinal(RouteModel route) => [
    for (final id in route.requiredIdsForFinal)
      if (!isMissionDone(id, route)) id,
  ];

  Set<String> doneMissionIds(RouteModel route) => {
    for (final id in route.allMissionIds)
      if (isMissionDone(id, route)) id,
  };

  LocationStatus statusOf(String locationId, RouteModel route) {
    if (!route.locationIds.contains(locationId)) return LocationStatus.locked;
    if (route.missions.containsKey(locationId) && isMissionDone(locationId, route)) {
      return LocationStatus.completed;
    }
    if (AppConfig.unlockAll ||
        discoveredLocationIds.contains(locationId) ||
        alternativeLocationIds.contains(locationId)) {
      return LocationStatus.discovered;
    }
    final index = route.locationIds.indexOf(locationId);
    if (index == 0 || (index > 0 && _physicalStepDone(route.locationIds[index - 1], route))) {
      return LocationStatus.available;
    }
    return LocationStatus.locked;
  }

  bool _physicalStepDone(String id, RouteModel route) =>
      route.missions.containsKey(id)
      ? isMissionDone(id, route)
      : discoveredLocationIds.contains(id) || alternativeLocationIds.contains(id);

  /// The location the group should work on now, or null when all is done.
  String? currentLocationId(RouteModel route) {
    for (final id in route.locationIds) {
      if (_physicalStepDone(id, route)) continue;
      final s = statusOf(id, route);
      if (s == LocationStatus.available || s == LocationStatus.discovered) {
        return id;
      }
    }
    return null;
  }

  ProgressState copyWith({
    String? routeId,
    PlayMode? mode,
    bool? safetyAccepted,
    Set<String>? discoveredLocationIds,
    Set<String>? completedMissionIds,
    Set<String>? clueIds,
    QuizResult? preQuiz,
    QuizResult? postQuiz,
    bool clearPreQuiz = false,
    bool clearPostQuiz = false,
    bool? finalMissionCompleted,
    bool? reduceMotion,
    bool? devModeUnlocked,
    Set<String>? educationCompletedMissionIds,
    Set<String>? alternativeLocationIds,
    bool? legacyFinalMissionCompleted,
  }) => ProgressState(
    routeId: routeId ?? this.routeId,
    mode: mode ?? this.mode,
    safetyAccepted: safetyAccepted ?? this.safetyAccepted,
    discoveredLocationIds: discoveredLocationIds ?? this.discoveredLocationIds,
    completedMissionIds: completedMissionIds ?? this.completedMissionIds,
    clueIds: clueIds ?? this.clueIds,
    preQuiz: clearPreQuiz ? null : (preQuiz ?? this.preQuiz),
    postQuiz: clearPostQuiz ? null : (postQuiz ?? this.postQuiz),
    finalMissionCompleted: finalMissionCompleted ?? this.finalMissionCompleted,
    reduceMotion: reduceMotion ?? this.reduceMotion,
    devModeUnlocked: devModeUnlocked ?? this.devModeUnlocked,
    educationCompletedMissionIds: educationCompletedMissionIds ?? this.educationCompletedMissionIds,
    alternativeLocationIds: alternativeLocationIds ?? this.alternativeLocationIds,
    legacyFinalMissionCompleted: legacyFinalMissionCompleted ?? this.legacyFinalMissionCompleted,
  );

  Map<String, dynamic> toJson() => {
    'schemaVersion': 2,
    'routeId': routeId,
    'mode': mode?.name,
    'safetyAccepted': safetyAccepted,
    'discoveredLocationIds': discoveredLocationIds.toList(),
    'completedMissionIds': completedMissionIds.toList(),
    'clueIds': clueIds.toList(),
    'preQuiz': preQuiz?.toJson(),
    'postQuiz': postQuiz?.toJson(),
    'finalMissionCompleted': finalMissionCompleted,
    'reduceMotion': reduceMotion,
    'devModeUnlocked': devModeUnlocked,
    'educationCompletedMissionIds': educationCompletedMissionIds.toList(),
    'alternativeLocationIds': alternativeLocationIds.toList(),
    'legacyFinalMissionCompleted': legacyFinalMissionCompleted,
  };

  factory ProgressState.fromJson(Map<String, dynamic> json) {
    Set<String> strings(String key) =>
        ((json[key] as List?) ?? const []).cast<String>().toSet();
    QuizResult? quiz(String key) => json[key] == null
        ? null
        : QuizResult.fromJson((json[key] as Map).cast<String, dynamic>());
    final modeName = json['mode'] as String?;
    final legacy = (json['schemaVersion'] as int? ?? 1) < 2;
    return ProgressState(
      routeId: json['routeId'] as String?,
      mode: modeName == null ? null : PlayMode.values.byName(modeName),
      safetyAccepted: json['safetyAccepted'] as bool? ?? false,
      discoveredLocationIds: strings('discoveredLocationIds'),
      completedMissionIds: strings('completedMissionIds'),
      clueIds: strings('clueIds'),
      preQuiz: quiz('preQuiz'),
      postQuiz: quiz('postQuiz'),
      finalMissionCompleted: !legacy && (json['finalMissionCompleted'] as bool? ?? false),
      reduceMotion: json['reduceMotion'] as bool? ?? false,
      devModeUnlocked: json['devModeUnlocked'] as bool? ?? false,
      educationCompletedMissionIds: strings('educationCompletedMissionIds'),
      alternativeLocationIds: strings('alternativeLocationIds'),
      legacyFinalMissionCompleted: (json['legacyFinalMissionCompleted'] as bool? ?? false) ||
          (legacy && (json['finalMissionCompleted'] as bool? ?? false)),
    );
  }
}
