import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../providers/lifestyle_provider.dart';
import '../theme/app_theme.dart';

class FastingScreen extends StatefulWidget {
  const FastingScreen({super.key});

  @override
  State<FastingScreen> createState() => _FastingScreenState();
}

class _FastingScreenState extends State<FastingScreen> {
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Consumer<LifestyleProvider>(
      builder: (context, life, _) {
        final active = life.fastStartedAt != null;
        final elapsed = life.currentFastDuration;
        final progress =
            (elapsed.inMinutes / (life.fastGoalHours * 60)).clamp(0.0, 1.0);
        final eatingWindowHours = 24 - life.fastGoalHours;
        final plannedEnd = active
            ? life.fastStartedAt!.add(Duration(hours: life.fastGoalHours))
            : null;
        return Scaffold(
          backgroundColor: p.background,
          appBar: AppBar(title: Text(l10n.fasting)),
          body: SafeArea(
            top: false,
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(22, 12, 22, 120),
                  sliver: SliverList.list(
                    children: [
                      Text(
                        l10n.fastingSubtitle,
                        style: TextStyle(color: p.textSecondary),
                      ),
                      const SizedBox(height: 24),
                      Container(
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          color: p.surface,
                          borderRadius: BorderRadius.circular(28),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.nights_stay_outlined),
                                const SizedBox(width: 9),
                                Expanded(
                                  child: Text(
                                    active
                                        ? l10n.fastingActiveBadge
                                        : l10n.fastingPlanBadge,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 22),
                            Semantics(
                              label:
                                  '${active ? l10n.fastedLabel : l10n.fastingHoursLabel}: ${active ? _duration(elapsed) : '${life.fastGoalHours}:00'}',
                              child: SizedBox(
                                width: 210,
                                height: 210,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    SizedBox.expand(
                                      child: CircularProgressIndicator(
                                        value: active ? progress : 0,
                                        strokeWidth: 13,
                                        backgroundColor: p.surfaceRaised,
                                        color: p.brand,
                                        strokeCap: StrokeCap.round,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(22),
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              active
                                                  ? _duration(elapsed)
                                                  : '${life.fastGoalHours}:00',
                                              style: TextStyle(
                                                fontSize: 36,
                                                fontWeight: FontWeight.w700,
                                                color: p.textPrimary,
                                              ),
                                            ),
                                            Text(
                                              active
                                                  ? l10n.fastedLabel
                                                  : l10n.fastingHoursLabel,
                                              style: TextStyle(
                                                color: p.textSecondary,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 18),
                            Text(
                              active
                                  ? l10n.fastingWindowActive(
                                      L10nHelpers.formatTime(
                                        context,
                                        life.fastStartedAt!,
                                      ),
                                      L10nHelpers.formatTime(
                                        context,
                                        plannedEnd!,
                                      ),
                                    )
                                  : l10n.fastingScheduleInfo(
                                      life.fastGoalHours,
                                      eatingWindowHours,
                                    ),
                              textAlign: TextAlign.center,
                              style: TextStyle(color: p.textSecondary),
                            ),
                            const SizedBox(height: 20),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () async {
                                  if (active) {
                                    final result = await life.endFast();
                                    if (context.mounted && result != null) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            l10n.fastingSavedToast(
                                              _duration(result.duration),
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                  } else {
                                    await life.startFast();
                                  }
                                },
                                child: Text(
                                  active ? l10n.endFasting : l10n.startFasting,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      _card(
                        context,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.chooseFastingSchedule,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 14),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                for (final h in [12, 14, 16, 18, 20])
                                  ChoiceChip(
                                    label: Text('$h:${24 - h}'),
                                    selected: life.fastGoalHours == h,
                                    onSelected: active
                                        ? null
                                        : (_) => life.setFastGoalHours(h),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              l10n.fastingExampleHint,
                              style: TextStyle(
                                color: p.textSecondary,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      _card(
                        context,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.history,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            if (life.fastHistory.isEmpty)
                              Text(
                                l10n.fastingHistoryEmpty,
                                style: TextStyle(color: p.textSecondary),
                              )
                            else
                              for (final entry in life.fastHistory.take(5))
                                ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  leading: Icon(
                                    Icons.check_circle_outline,
                                    color: p.brand,
                                  ),
                                  title: Text(_duration(entry.duration)),
                                  subtitle: Text(
                                    '${L10nHelpers.formatDayMonth(context, entry.startedAt)} · ${L10nHelpers.formatTime(context, entry.startedAt)}',
                                  ),
                                ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      _card(
                        context,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.fastingTipTitle,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              l10n.fastingTipBody,
                              style: TextStyle(
                                color: p.textSecondary,
                                height: 1.45,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _card(BuildContext context, {required Widget child}) => Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: context.palette.surface,
          borderRadius: BorderRadius.circular(22),
        ),
        child: child,
      );

  String _duration(Duration d) =>
      '${d.inHours.toString().padLeft(2, '0')}:${(d.inMinutes % 60).toString().padLeft(2, '0')}';
}
