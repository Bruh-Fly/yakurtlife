import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../providers/app_provider.dart';
import '../providers/lifestyle_provider.dart';
import '../services/share_card_service.dart';
import '../theme/app_theme.dart';
import '../widgets/charts/progress_charts_section.dart';
import 'day_summary_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  DateTime _month = DateTime(DateTime.now().year, DateTime.now().month);
  DateTime _selected =
      DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    final locale = L10nHelpers.localeTag(context);
    final monday = DateTime(2024, 1, 1); // Monday
    final weekdayLabels = [
      for (var i = 0; i < 7; i++)
        DateFormat.EEEEE(locale).format(monday.add(Duration(days: i))),
    ];
    return Consumer2<AppProvider, LifestyleProvider>(
      builder: (context, app, life, _) {
        final entries = app.mealsForDate(_selected);
        final kcal = entries.fold<int>(0, (sum, entry) => sum + entry.calories);
        final loggedDates = app.mealsGroupedByDate.keys.toSet();
        final dayCount = app.mealsGroupedByDate.length;
        final greenStart = _selected.subtract(const Duration(days: 29));
        final greenCount = app.mealsGroupedByDate.entries
            .where(
              (entry) =>
                  !entry.key.isBefore(
                    DateTime(
                      greenStart.year,
                      greenStart.month,
                      greenStart.day,
                    ),
                  ) &&
                  !entry.key.isAfter(
                    DateTime(_selected.year, _selected.month, _selected.day),
                  ) &&
                  entry.value
                          .fold<int>(0, (sum, meal) => sum + meal.calories) <=
                      app.calorieGoal,
            )
            .length;
        final change = life.weightHistory.length > 1
            ? life.weightHistory.first - life.weightHistory.last
            : 0.0;
        final firstWeekday = DateTime(_month.year, _month.month, 1).weekday;
        final days = DateUtils.getDaysInMonth(_month.year, _month.month);
        final cellCount = ((firstWeekday - 1 + days + 6) ~/ 7) * 7;
        return Scaffold(
          backgroundColor: p.background,
          appBar: AppBar(
            title: Text(L10nHelpers.formatMediumDate(context, _selected)),
            actions: [
              IconButton(
                tooltip: l10n.chooseDate,
                onPressed: _pickDate,
                icon: const Icon(Icons.calendar_month_outlined),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 30),
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => _changeMonth(-1),
                    icon: Icon(Icons.chevron_left, color: p.brand),
                  ),
                  Expanded(
                    child: Text(
                      L10nHelpers.formatMonthYear(context, _month),
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  IconButton(
                    onPressed: () => _changeMonth(1),
                    icon: Icon(Icons.chevron_right, color: p.brand),
                  ),
                ],
              ),
              const SizedBox(height: 9),
              Row(
                children: [
                  for (final label in weekdayLabels)
                    Expanded(
                      child: Center(
                        child: Text(
                          label,
                          style: TextStyle(
                            color: p.textSecondary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 5),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: cellCount,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  mainAxisExtent: 48,
                ),
                itemBuilder: (context, index) {
                  final day = index - firstWeekday + 2;
                  if (day < 1 || day > days) {
                    return const SizedBox.shrink();
                  }
                  final date = DateTime(_month.year, _month.month, day);
                  final selected = DateUtils.isSameDay(date, _selected);
                  final hasMeals = loggedDates
                      .any((logged) => DateUtils.isSameDay(logged, date));
                  final total = app
                      .mealsForDate(date)
                      .fold<int>(0, (sum, meal) => sum + meal.calories);
                  final good = hasMeals && total <= app.calorieGoal;
                  return InkWell(
                    onTap: () => setState(() => _selected = date),
                    borderRadius: BorderRadius.circular(18),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: selected ? p.brand : Colors.transparent,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '$day',
                            style: TextStyle(
                              color: selected ? p.onBrand : p.textPrimary,
                              fontWeight:
                                  selected ? FontWeight.w800 : FontWeight.w500,
                            ),
                          ),
                        ),
                        if (hasMeals)
                          Container(
                            width: 5,
                            height: 5,
                            decoration: BoxDecoration(
                              color: good ? p.brand : p.error,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  _stat(
                    '🏆',
                    l10n.activeDaysLabel,
                    l10n.activeDaysCount(dayCount),
                  ),
                  _stat('✅', l10n.greenDaysLabel, '$greenCount / 30'),
                  _stat(
                    '⚖️',
                    l10n.weight,
                    '${change >= 0 ? '+' : ''}${L10nHelpers.formatDecimal(context, change)} kg',
                  ),
                ],
              ),
              const SizedBox(height: 22),
              const ProgressChartsSection(),
              const SizedBox(height: 22),
              OutlinedButton.icon(
                onPressed: () => ShareCardService.shareSuccess(
                  context: context,
                  date: _selected,
                  calories: kcal,
                  goal: app.calorieGoal,
                  meals: entries.length,
                  activeDays: dayCount,
                  greenDays: greenCount,
                  weightChange: change,
                ),
                icon: Icon(Icons.share, color: p.brand),
                label: Text(
                  l10n.shareSuccess,
                  style: TextStyle(color: p.brand),
                ),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(56),
                  backgroundColor: p.surface,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${l10n.meals} · ${L10nHelpers.formatDayMonth(context, _selected)}',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  Text(
                    '${L10nHelpers.formatInt(context, kcal)} ${l10n.kcal}',
                    style: TextStyle(
                      color: p.textSecondary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (entries.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 22),
                  child: Text(
                    l10n.noMealsRecordedDay,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: p.textSecondary),
                  ),
                )
              else
                for (final meal in entries)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Text(
                      _foodEmoji(meal.name),
                      style: const TextStyle(fontSize: 25),
                    ),
                    title: Text(meal.name),
                    subtitle: Text(
                      '${meal.serving} · P ${L10nHelpers.formatDecimal(context, meal.protein)} g · C ${L10nHelpers.formatDecimal(context, meal.carbs)} g · F ${L10nHelpers.formatDecimal(context, meal.fat)} g',
                    ),
                    trailing: Text(
                      '${L10nHelpers.formatInt(context, meal.calories)} ${l10n.kcal}',
                    ),
                  ),
              const SizedBox(height: 8),
              FilledButton.tonalIcon(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => DaySummaryScreen(date: _selected),
                  ),
                ),
                icon: const Icon(Icons.list_alt),
                label: Text(l10n.viewDayDetails),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _stat(String emoji, String name, String value) => Expanded(
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 25)),
            const SizedBox(height: 6),
            Text(
              name,
              textAlign: TextAlign.center,
              style: TextStyle(color: context.palette.textSecondary),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ],
        ),
      );

  String _foodEmoji(String name) {
    final n = name.toLowerCase();
    if (n.contains('rice')) return '🍚';
    if (n.contains('chicken')) return '🐥';
    if (n.contains('egg')) return '🥚';
    if (n.contains('coffee')) return '☕';
    if (n.contains('fish')) return '🐟';
    return '🍽️';
  }

  void _changeMonth(int delta) =>
      setState(() => _month = DateTime(_month.year, _month.month + delta));

  Future<void> _pickDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: _selected,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (selected != null && mounted) {
      setState(() {
        _selected = selected;
        _month = DateTime(selected.year, selected.month);
      });
    }
  }
}
