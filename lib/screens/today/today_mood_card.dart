import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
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
    final l10n = context.l10n;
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
                Expanded(
                  child: Text(
                    l10n.howWasYourDay,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                TextButton(
                  onPressed: onEditNote,
                  child: Text(life.note.isEmpty ? l10n.addNote : l10n.edit),
                ),
              ],
            ),
            Text(
              L10nHelpers.moodLabel(l10n, life.mood),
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
