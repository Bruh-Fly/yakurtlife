import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../constants/activity_constants.dart';
import '../../providers/lifestyle_provider.dart';
import '../../services/health_connect_service.dart';

abstract final class TodayDialogs {
  static Future<void> editSteps(
    BuildContext context,
    LifestyleProvider life,
  ) async {
    final controller = TextEditingController(text: '${life.steps}');
    try {
      final result = await showDialog<int>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Track steps manually'),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(suffixText: 'steps'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Hủy'),
            ),
            TextButton(
              onPressed: () =>
                  Navigator.pop(context, int.tryParse(controller.text)),
              child: const Text('Lưu'),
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
    try {
      final steps = await healthService.connectAndReadTodaySteps();
      if (!context.mounted) return;
      if (steps == null) {
        messenger.showSnackBar(
          const SnackBar(
            content: Text('Health Connect permission was not granted.'),
          ),
        );
        return;
      }
      await life.setSteps(steps);
      if (context.mounted) {
        messenger.showSnackBar(
          SnackBar(content: Text('Synced $steps steps from Health Connect.')),
        );
      }
    } catch (_) {
      if (context.mounted) {
        messenger.showSnackBar(
          const SnackBar(
            content: Text(
              'Install and set up Health Connect, then connect apps such as Samsung Health inside it.',
            ),
          ),
        );
      }
    }
  }

  static Future<void> editWeightGoal(
    BuildContext context,
    LifestyleProvider life,
  ) async {
    final controller =
        TextEditingController(text: life.goalWeightKg.toStringAsFixed(1));
    try {
      final result = await showDialog<double>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Weight goal'),
          content: TextField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(suffixText: 'kg'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(
                context,
                double.tryParse(controller.text.replaceAll(',', '.')),
              ),
              child: const Text('Save'),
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
        builder: (context, setSheet) => SafeArea(
          child: SizedBox(
            height: MediaQuery.sizeOf(context).height * .78,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(18),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Add activity',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () => _addCustomActivity(context, life),
                        icon: const Icon(Icons.add),
                        label: const Text('Custom'),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: TextField(
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.search),
                      hintText: 'Search activities',
                    ),
                    onChanged: (v) => setSheet(() => query = v),
                  ),
                ),
                Expanded(
                  child: ListView(
                    children: [
                      for (final a in activities.where(
                        (e) => e.$1.toLowerCase().contains(query.toLowerCase()),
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
        ),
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
    final controller = TextEditingController();
    try {
      final name = await showDialog<String>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Add personal activity'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(labelText: 'Activity name'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, controller.text.trim()),
              child: const Text('Add'),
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
    final minutes = TextEditingController(text: '30');
    final distance = TextEditingController();
    final note = TextEditingController();
    try {
      final usesDistance = ActivityConstants.distanceKeywords
          .any((v) => name.toLowerCase().contains(v));
      final result = await showDialog<(int, double?, String)>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(name),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: minutes,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Duration',
                    suffixText: 'min',
                  ),
                ),
                if (usesDistance)
                  TextField(
                    controller: distance,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Distance',
                      suffixText: 'km',
                    ),
                  ),
                TextField(
                  controller: note,
                  maxLines: 2,
                  decoration: const InputDecoration(labelText: 'Note'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(
                context,
                (
                  int.tryParse(minutes.text) ?? 0,
                  double.tryParse(distance.text.replaceAll(',', '.')),
                  note.text,
                ),
              ),
              child: const Text('Save'),
            ),
          ],
        ),
      );
      if (result == null || result.$1 <= 0) return;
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
        builder: (context) => StatefulBuilder(
          builder: (context, setSheet) => Padding(
            padding: EdgeInsets.fromLTRB(
              22,
              20,
              22,
              MediaQuery.viewInsetsOf(context).bottom + 22,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'How was your day?',
                  style: Theme.of(context).textTheme.titleMedium,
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
                  decoration: const InputDecoration(labelText: 'Add a note'),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: const Text('Save note'),
                  ),
                ),
              ],
            ),
          ),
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
