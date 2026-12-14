import '../config/app_config.dart';
import 'location_text_model.dart';
import 'mission_model.dart';
import 'quiz_model.dart';

class RouteModel {
  const RouteModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.locationIds,
    required this.estimatedDistance,
    required this.estimatedDuration,
    required this.difficulty,
    required this.texts,
    required this.missions,
    required this.finalMission,
    required this.preQuiz,
    required this.postQuiz,
    this.digitalMissions = const {},
    this.requiredMissionIds = const [],
    this.finalMissionBuilder,
    this.imageAsset,
    this.intro,
  });

  final String id;
  final String title;
  final String subtitle;
  final String description;

  /// Bestaande fysieke volgorde; de digitale eindmissie is hiervan gescheiden.
  final List<String> locationIds;

  final String estimatedDistance;
  final String estimatedDuration;
  final String difficulty;
  final String? imageAsset;

  /// Introductie op het niveau van deze route.
  final String? intro;

  /// Inhoud op het niveau van deze route, per locatie-id.
  final Map<String, LocationText> texts;
  final Map<String, Mission> missions;
  final Mission finalMission;
  final Quiz preQuiz;
  final Quiz postQuiz;
  final Map<String, Mission> digitalMissions;
  final List<String> requiredMissionIds;
  final Mission Function(Set<String> completedDesignIds)? finalMissionBuilder;

  String get startLocationId => locationIds.first;
  String get endLocationId => locationIds.last;

  /// Een fysieke laatste missie mag niet verdwijnen door haar positie.
  List<String> get missionLocationIds =>
      locationIds.where(missions.containsKey).toList();

  List<String> get allMissionIds => [
    ...missionLocationIds,
    ...digitalMissions.keys.where((id) => !missions.containsKey(id)),
  ];

  /// Standaard: alle gewone én digitale missies, niet het fysieke eindpunt.
  List<String> get requiredIdsForFinal =>
      requiredMissionIds.isEmpty ? allMissionIds : requiredMissionIds;

  Mission? missionById(String id) => missions[id] ?? digitalMissions[id];

  Mission finalMissionFor(Set<String> completedIds) {
    final builder = finalMissionBuilder;
    if (builder == null) return finalMission;
    final designs = <String>{
      for (final id in AppConfig.unlockAll ? allMissionIds : completedIds)
        if (missionById(id)?.designId != null) missionById(id)!.designId!,
    };
    return builder(designs);
  }
}
