import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../constants/nutrition_constants.dart';
import '../l10n/l10n.dart';
import '../providers/app_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/guest_sign_in_dialog.dart';
import '../widgets/motion_widgets.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) => Consumer<AppProvider>(
        builder: (context, app, _) {
          final p = context.palette;
          final l10n = context.l10n;
          final today = DateTime.now();
          final todayOnly = DateTime(today.year, today.month, today.day);
          final monday = todayOnly.subtract(Duration(days: today.weekday - 1));
          final locale = L10nHelpers.localeTag(context);
          final nextMilestone = NutritionConstants.streakMilestones.firstWhere(
            (milestone) => milestone > app.currentStreak,
            orElse: () => app.currentStreak + 7,
          );
          final milestoneProgress =
              (app.currentStreak / nextMilestone).clamp(0.0, 1.0);
          final chests = [
            (
              id: 'morning',
              title: l10n.chestMorningTitle,
              subtitle: l10n.chestMorningSub,
            ),
            (
              id: 'midday',
              title: l10n.chestMiddayTitle,
              subtitle: l10n.chestMiddaySub,
            ),
            (
              id: 'evening',
              title: l10n.chestEveningTitle,
              subtitle: l10n.chestEveningSub,
            ),
          ];

          return Scaffold(
            appBar: AppBar(
              title: Text(l10n.streakAndDiamonds),
              actions: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 18),
                  child: Row(
                    children: [
                      Icon(
                        Icons.diamond_rounded,
                        color: p.diamond,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        L10nHelpers.formatInt(context, app.diamonds),
                        style: TextStyle(
                          color: p.diamond,
                          fontWeight: FontWeight.w800,
                          fontSize: 17,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            body: app.isGuestMode
                ? ListView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(18, 16, 18, 28),
                    children: [
                      GuestAccountNoticeCard(
                        featureTitle: l10n.guestFeatureRewards,
                      ),
                    ],
                  )
                : ListView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
                    children: [
                      _StreakHero(
                        streak: app.currentStreak,
                        todayTracked: app.loggedDays.contains(todayOnly),
                        longest: app.longestStreak,
                      ),
                      const SizedBox(height: 16),
                      _SectionTitle(l10n.yourNextMilestone),
                      _MilestoneCard(
                        streak: app.currentStreak,
                        target: nextMilestone,
                        reward: NutritionConstants
                                .streakMilestoneRewards[nextMilestone] ??
                            0,
                        progress: milestoneProgress,
                      ),
                      const SizedBox(height: 17),
                      _SectionTitle(l10n.thisWeek),
                      _WeekActivity(
                        monday: monday,
                        loggedDays: app.streakDays,
                        locale: locale,
                      ),
                      const SizedBox(height: 17),
                      _SectionTitle(l10n.todaysDiamondChests),
                      Text(
                        l10n.chestsHint,
                        style: TextStyle(color: p.textSecondary, height: 1.4),
                      ),
                      const SizedBox(height: 10),
                      for (final chest in chests)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 9),
                          child: _ChestCard(
                            title: chest.title,
                            subtitle: chest.subtitle,
                            unlocked: app.chestUnlocked(todayOnly, chest.id),
                            claimed: app.chestClaimed(todayOnly, chest.id),
                            onClaim: () async {
                              final messenger = ScaffoldMessenger.of(context);
                              try {
                                final claimed =
                                    await app.claimChest(todayOnly, chest.id);
                                if (claimed) {
                                  messenger.showSnackBar(
                                    SnackBar(
                                        content: Text(l10n.chestClaimedToast)),
                                  );
                                }
                              } catch (error) {
                                messenger.showSnackBar(
                                  SnackBar(
                                    content:
                                        Text(L10nHelpers.apiError(l10n, error)),
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                      const SizedBox(height: 12),
                      _SectionTitle(l10n.streakShop),
                      _ShopCard(
                        inventory: app.streakFreezers,
                        balance: app.diamonds,
                        onBuy: () async {
                          final messenger = ScaffoldMessenger.of(context);
                          if (app.streakFreezers >= 2) {
                            messenger.showSnackBar(
                              SnackBar(content: Text(l10n.shieldLimitToast)),
                            );
                            return;
                          }
                          if (app.diamonds < 60) {
                            messenger.showSnackBar(
                              SnackBar(
                                  content: Text(l10n.shieldNeedDiamondsToast)),
                            );
                            return;
                          }
                          try {
                            final bought = await app.buyStreakFreezer();
                            if (bought) {
                              messenger.showSnackBar(
                                SnackBar(content: Text(l10n.shieldAddedToast)),
                              );
                            }
                          } catch (error) {
                            messenger.showSnackBar(
                              SnackBar(
                                content:
                                    Text(L10nHelpers.apiError(l10n, error)),
                              ),
                            );
                          }
                        },
                      ),
                      const SizedBox(height: 10),
                      Text(
                        l10n.rewardsSyncNote,
                        style: TextStyle(
                          color: p.textSecondary,
                          fontSize: 11,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
          );
        },
      );
}

class _StreakHero extends StatelessWidget {
  const _StreakHero({
    required this.streak,
    required this.todayTracked,
    required this.longest,
  });

  final int streak;
  final int longest;
  final bool todayTracked;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 15),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [p.streakSurfaceStart, p.streakSurfaceEnd],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(27),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        L10nHelpers.formatInt(context, streak),
                        style: TextStyle(
                          fontSize: 55,
                          height: 1,
                          color: p.streak,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -2,
                        ),
                      ),
                    ),
                    Text(
                      l10n.dayStreak,
                      style: TextStyle(
                        fontSize: 20,
                        color: p.streakInk,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.local_fire_department_rounded,
                size: 80,
                color: p.streakAccent,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
            decoration: BoxDecoration(
              color: p.surface,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Text('🍎', style: TextStyle(fontSize: 28)),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        todayTracked
                            ? l10n.loggedTodayTitle
                            : l10n.trackFoodStreakTitle,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        todayTracked
                            ? l10n.loggedTodaySub
                            : l10n.trackFoodStreakSub,
                        style: TextStyle(color: p.textSecondary, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 11),
          Text(
            '${l10n.longestStreak}  ·  ${L10nHelpers.formatInt(context, longest)} ${l10n.daysUnit}',
            style: TextStyle(
              color: p.streakInk,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(2, 0, 2, 9),
        child: Text(
          title,
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(fontSize: 19, fontWeight: FontWeight.w800),
        ),
      );
}

class _MilestoneCard extends StatelessWidget {
  const _MilestoneCard({
    required this.streak,
    required this.target,
    required this.reward,
    required this.progress,
  });

  final int streak;
  final int target;
  final int reward;
  final double progress;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Semantics(
      label: '${l10n.milestoneDays(target)}: $streak / $target',
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: p.surface,
          borderRadius: BorderRadius.circular(23),
          border: Border.all(color: p.outline, width: 1.4),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.milestoneDays(target),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Text('$streak/$target'),
              ],
            ),
            const SizedBox(height: 14),
            ClipRRect(
              borderRadius: BorderRadius.circular(99),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 12,
                color: p.streakAccent,
                backgroundColor: p.surfaceRaised,
              ),
            ),
            const SizedBox(height: 7),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (final day in [0, (target / 2).round(), target])
                  Text(
                    '$day',
                    style: TextStyle(
                      color: p.textSecondary,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  Icons.diamond_rounded,
                  color: p.diamond,
                  size: 17,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    l10n.reachTargetEarn(target, reward),
                    style: TextStyle(
                      color: p.textSecondary,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _WeekActivity extends StatelessWidget {
  const _WeekActivity({
    required this.monday,
    required this.loggedDays,
    required this.locale,
  });

  final DateTime monday;
  final Set<DateTime> loggedDays;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final today = DateTime.now();
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(23),
        border: Border.all(color: p.outline, width: 1.4),
      ),
      child: Row(
        children: [
          for (var i = 0; i < 7; i++)
            Expanded(
              child: Column(
                children: [
                  Text(
                    DateFormat.E(locale).format(monday.add(Duration(days: i))),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      color: p.textSecondary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 9),
                  Icon(
                    Icons.local_fire_department_rounded,
                    size: 26,
                    color: loggedDays.contains(monday.add(Duration(days: i)))
                        ? p.streak
                        : p.outline,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${monday.add(Duration(days: i)).day}',
                    style: TextStyle(
                      fontSize: 11,
                      color: DateUtils.isSameDay(
                        monday.add(Duration(days: i)),
                        today,
                      )
                          ? p.streak
                          : p.textSecondary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _ChestCard extends StatelessWidget {
  const _ChestCard({
    required this.title,
    required this.subtitle,
    required this.unlocked,
    required this.claimed,
    required this.onClaim,
  });

  final String title;
  final String subtitle;
  final bool unlocked;
  final bool claimed;
  final VoidCallback onClaim;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    final ready = unlocked && !claimed;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: ready ? p.diamondBorder : p.outline,
          width: 1.4,
        ),
        boxShadow: [
          BoxShadow(
            color: p.scrim.withValues(alpha: 0.07),
            blurRadius: 4,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: ready ? p.diamondSoft : p.surfaceRaised,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              ready ? Icons.card_giftcard_rounded : Icons.lock_rounded,
              color: ready ? p.diamond : p.textSecondary,
              size: 30,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  claimed ? l10n.claimed5Diamonds : subtitle,
                  style: TextStyle(
                    color: p.textSecondary,
                    fontSize: 12,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 6),
                if (ready)
                  BounceTapScale(
                    onTap: onClaim,
                    borderRadius: BorderRadius.circular(8),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 48),
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.diamond_rounded,
                              size: 18,
                              color: p.diamond,
                            ),
                            const SizedBox(width: 3),
                            Flexible(
                              child: Text(
                                l10n.claim5Diamonds,
                                style: TextStyle(
                                  color: p.diamond,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                else
                  Text(
                    claimed ? l10n.collected : l10n.locked,
                    style: TextStyle(
                      color: claimed ? p.diamond : p.textSecondary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ShopCard extends StatelessWidget {
  const _ShopCard({
    required this.inventory,
    required this.balance,
    required this.onBuy,
  });

  final int inventory;
  final int balance;
  final VoidCallback onBuy;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: p.outline, width: 1.4),
      ),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: p.diamondSoft,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              Icons.shield_moon_rounded,
              color: p.diamond,
              size: 34,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.streakShield,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  l10n.streakShieldDesc,
                  style: TextStyle(
                    color: p.textSecondary,
                    fontSize: 12,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Icon(
                      Icons.diamond_rounded,
                      size: 18,
                      color: p.diamond,
                    ),
                    Text(
                      ' 60 · ${l10n.owned} $inventory/2',
                      style: TextStyle(
                        color: p.diamond,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          FilledButton(
            onPressed: balance >= 60 && inventory < 2 ? onBuy : null,
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              backgroundColor: p.diamond,
              foregroundColor: p.onDiamond,
            ),
            child: Text(l10n.getAction),
          ),
        ],
      ),
    );
  }
}
