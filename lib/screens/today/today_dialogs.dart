import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../constants/activity_constants.dart';
import '../../l10n/l10n.dart';
import '../../providers/lifestyle_provider.dart';
import '../../services/health_connect_service.dart';

abstract final class TodayDialogs {
  static Future<void> editSteps(
    BuildContext context,
    LifestyleProvider life,
  ) async {
    final l10n = context.l10n;
    final controller = TextEditingController(text: '${life.steps}');
    try {
      final result = await showDialog<int>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(l10n.trackStepsManually),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(suffixText: l10n.stepsUnit),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(l10n.cancel),
            ),
            TextButton(
              onPressed: () =>
                  Navigator.pop(dialogContext, int.tryParse(controller.text)),
              child: Text(l10n.save),
            ),
          ],
        ),
      );
      if (result != null) {
        await life.setSteps(result);
      }
    } finally {
      controller.dispose();
    }
  }

  static Future<void> connectHealth(
    BuildContext context,
    LifestyleProvider life,
  ) async {
    final healthService = context.read<HealthConnectService>();
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    try {
      final steps = await healthService.connectAndReadTodaySteps();
      if (!context.mounted) {
        return;
      }
      if (steps == null) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.healthConnectDenied)),
        );
        return;
      }
      await life.setSteps(steps);
      if (context.mounted) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.healthConnectSynced(steps))),
        );
      }
    } catch (_) {
      if (context.mounted) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.healthConnectSetupHint)),
        );
      }
    }
  }

  static Future<void> editWeightGoal(
    BuildContext context,
    LifestyleProvider life,
  ) async {
    final l10n = context.l10n;
    final controller =
        TextEditingController(text: life.goalWeightKg.toStringAsFixed(1));
    try {
      final result = await showDialog<double>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(l10n.weightGoal),
          content: TextField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(suffixText: 'kg'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(l10n.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(
                dialogContext,
                double.tryParse(controller.text.replaceAll(',', '.')),
              ),
              child: Text(l10n.save),
            ),
          ],
        ),
      );
      if (result != null && result > 0) {
        await life.setWeightGoal(result);
      }
    } finally {
      controller.dispose();
    }
  }

  static Future<void> addActivity(
    BuildContext context,
    LifestyleProvider life,
  ) async {
    var query = '';
    final activities = [
      ...ActivityConstants.activityMet.entries.map((e) => (e.key, e.value)),
      ...life.customActivities.map((e) => (e, 3.5)),
    ]..sort((a, b) => a.$1.toLowerCase().compareTo(b.$1.toLowerCase()));

    final chosen = await showModalBottomSheet<(String, double)>(
      context: context,
      isScrollControlled: true,
      builder: (sheet) => StatefulBuilder(
        builder: (sheetContext, setSheet) {
          final l10n = sheetContext.l10n;
          return SafeArea(
            child: SizedBox(
              height: MediaQuery.sizeOf(sheetContext).height * .78,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(18),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            l10n.addActivity,
                            style: Theme.of(sheetContext).textTheme.titleLarge,
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () =>
                              _addCustomActivity(sheetContext, life),
                          icon: const Icon(Icons.add),
                          label: Text(l10n.custom),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: TextField(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        hintText: l10n.searchActivities,
                      ),
                      onChanged: (v) => setSheet(() => query = v),
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      children: [
                        for (final a in activities.where(
                          (e) =>
                              e.$1.toLowerCase().contains(query.toLowerCase()),
                        ))
                          ListTile(
                            leading: Text(
                              ActivityConstants.activityCharacter(a.$1),
                              style: const TextStyle(fontSize: 23),
                            ),
                            title: Text(a.$1),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => Navigator.pop(sheet, a),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
    if (chosen != null && context.mounted) {
      await _recordActivity(context, life, chosen.$1, chosen.$2);
    }
  }

  static Future<void> _addCustomActivity(
    BuildContext context,
    LifestyleProvider life,
  ) async {
    final l10n = context.l10n;
    final controller = TextEditingController();
    try {
      final name = await showDialog<String>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(l10n.addPersonalActivity),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(labelText: l10n.activityName),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(l10n.cancel),
            ),
            TextButton(
              onPressed: () =>
                  Navigator.pop(dialogContext, controller.text.trim()),
              child: Text(l10n.add),
            ),
          ],
        ),
      );
      if (name != null && name.isNotEmpty) {
        await life.addCustomActivity(name);
        if (context.mounted) {
          Navigator.pop(context, (name, 3.5));
        }
      }
    } finally {
      controller.dispose();
    }
  }

  static Future<void> _recordActivity(
    BuildContext context,
    LifestyleProvider life,
    String name,
    double met,
  ) async {
    final l10n = context.l10n;
    final minutes = TextEditingController(text: '30');
    final distance = TextEditingController();
    final note = TextEditingController();
    try {
      final usesDistance = ActivityConstants.distanceKeywords
          .any((v) => name.toLowerCase().contains(v));
      final result = await showDialog<(int, double?, String)>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(name),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: minutes,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: l10n.duration,
                    suffixText: l10n.minUnit,
                  ),
                ),
                if (usesDistance)
                  TextField(
                    controller: distance,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: l10n.distance,
                      suffixText: 'km',
                    ),
                  ),
                TextField(
                  controller: note,
                  maxLines: 2,
                  decoration: InputDecoration(labelText: l10n.note),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(l10n.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(
                dialogContext,
                (
                  int.tryParse(minutes.text) ?? 0,
                  double.tryParse(distance.text.replaceAll(',', '.')),
                  note.text,
                ),
              ),
              child: Text(l10n.save),
            ),
          ],
        ),
      );
      if (result == null || result.$1 <= 0) {
        return;
      }
      final burned =
          (met * 3.5 * life.currentWeightKg / 200 * result.$1).round();
      await life.addActivity(
        name: name,
        minutes: result.$1,
        calories: burned,
        distanceKm: result.$2,
        note: result.$3,
      );
    } finally {
      minutes.dispose();
      distance.dispose();
      note.dispose();
    }
  }

  static Future<void> editNote(
    BuildContext context,
    LifestyleProvider life,
  ) async {
    var mood = life.mood;
    final note = TextEditingController(text: life.note);
    try {
      final result = await showModalBottomSheet<bool>(
        context: context,
        isScrollControlled: true,
        builder: (sheetContext) => StatefulBuilder(
          builder: (sheetContext, setSheet) {
            final l10n = sheetContext.l10n;
            return Padding(
              padding: EdgeInsets.fromLTRB(
                22,
                20,
                22,
                MediaQuery.viewInsetsOf(sheetContext).bottom + 22,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.howWasYourDay,
                    style: Theme.of(sheetContext).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 7,
                    children: [
                      for (var i = 1; i <= 5; i++)
                        ChoiceChip(
                          label: Text(ActivityConstants.moodEmojis[i]),
                          selected: mood == i,
                          onSelected: (_) => setSheet(() => mood = i),
                        ),
                    ],
                  ),
                  TextField(
                    controller: note,
                    maxLines: 3,
                    decoration: InputDecoration(labelText: l10n.addANote),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(sheetContext, true),
                      child: Text(l10n.saveNote),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      );
      if (result == true) {
        await life.saveNote(mood: mood, note: note.text);
      }
    } finally {
      note.dispose();
    }
  }
}
