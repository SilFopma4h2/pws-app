import 'package:flutter/material.dart';

import '../../models/mission_model.dart';
import '../common/archive.dart';
import '../common/sources_sheet.dart';

/// Alleen missies met expliciete fase-11-metadata krijgen dit dossierkader.
class MissionContext extends StatelessWidget {
  const MissionContext({
    super.key,
    required this.mission,
    this.showSources = true,
  });

  final Mission mission;
  final bool showSources;

  @override
  Widget build(BuildContext context) {
    if (mission.designId == null &&
        mission.learningGoals.isEmpty &&
        mission.sources.isEmpty &&
        mission.observationInstruction == null) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DossierCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (mission.contentStatus == MissionContentStatus.concept) ...[
              ArchiveLabel('${mission.designId ?? ''} · Concept'),
              const SizedBox(height: 8),
              const Text(
                'Proefmissie — tekst, bronnen en opdracht moeten nog door '
                'beide leerlingen worden beoordeeld.',
              ),
              const SizedBox(height: 12),
            ],
            if (mission.observationInstruction != null) ...[
              Text(mission.observationInstruction!),
              const SizedBox(height: 12),
            ],
            if (mission.learningGoals.isNotEmpty) ...[
              Text(
                'Proefdoelen',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              for (final goal in mission.learningGoals)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(goal),
                ),
              const SizedBox(height: 8),
            ],
            if (mission.transitionNote != null) ...[
              Text(mission.transitionNote!),
              const SizedBox(height: 8),
            ],
            if (showSources) SourcesButton(sources: mission.sources),
          ],
        ),
      ),
    );
  }
}
