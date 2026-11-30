import 'package:flutter/material.dart';

import '../../models/mission_model.dart';
import 'info_cards.dart';

/// De notitie blijft alleen in dit schermgeheugen en wordt niet opgeslagen.
class ReflectionTask extends StatefulWidget {
  const ReflectionTask({super.key, required this.task, required this.onSubmit});

  final MissionTask task;
  final ValueChanged<Object> onSubmit;

  @override
  State<ReflectionTask> createState() => _ReflectionTaskState();
}

class _ReflectionTaskState extends State<ReflectionTask> {
  final _controller = TextEditingController();
  bool _showHints = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final task = widget.task;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (task.infoCards.isNotEmpty) ...[
          InfoCards(cards: task.infoCards),
          const SizedBox(height: 16),
        ],
        Text(task.prompt, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        const Text(
          'Denk rustig na of bespreek je antwoord. Er is geen score en je '
          'hoeft niets te typen.',
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _controller,
          minLines: 2,
          maxLines: 5,
          decoration: const InputDecoration(
            labelText: 'Notitie voor jezelf (optioneel)',
            helperText: 'Deze notitie wordt niet opgeslagen.',
            helperMaxLines: 2,
          ),
        ),
        if (task.hints.isNotEmpty) ...[
          TextButton.icon(
            onPressed: () => setState(() => _showHints = !_showHints),
            icon: const Icon(Icons.tips_and_updates_outlined),
            label: Text(_showHints ? 'Verberg de denkhulp' : 'Toon een hint'),
          ),
          if (_showHints)
            for (final hint in task.hints) Text(hint),
        ],
        const SizedBox(height: 12),
        FilledButton(
          onPressed: () => widget.onSubmit(_controller.text),
          child: const Text('Bekijk voorbeeldargumenten'),
        ),
      ],
    );
  }
}
