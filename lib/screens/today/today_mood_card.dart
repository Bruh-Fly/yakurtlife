import 'package:flutter/material.dart';

import '../../providers/lifestyle_provider.dart';
import '../../theme/app_theme.dart';

class MoodNoteCard extends StatelessWidget {
  const MoodNoteCard({
    super.key,
    required this.life,
    required this.onEditNote,
  });

  final LifestyleProvider life;
  final VoidCallback onEditNote;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    const moodLabels = [
      '',
      'Not great',
      'Okay',
      'Good',
      'Very good',
      'Excellent',
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Container(
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          color: p.surface,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'How was your day?',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                TextButton(
                  onPressed: onEditNote,
                  child: Text(life.note.isEmpty ? 'Add Note' : 'Edit'),
                ),
              ],
            ),
            Text(
              life.mood == 0
                  ? 'Track your health & feelings'
                  : moodLabels[life.mood.clamp(0, 5)],
              style: TextStyle(color: p.textSecondary),
            ),
            if (life.note.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 7),
                child: Text(life.note),
              ),
          ],
        ),
      ),
    );
  }
}
