import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../constants/nutrition_constants.dart';
import '../providers/app_provider.dart';
import '../providers/language_provider.dart';
import '../services/api_exception.dart';
import '../services/app_text.dart';
import '../theme/app_theme.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) => Consumer<AppProvider>(
        builder: (context, app, _) {
          final p = context.palette;
          final today = DateTime.now();
          final todayOnly = DateTime(today.year, today.month, today.day);
          final monday = todayOnly.subtract(Duration(days: today.weekday - 1));
          final locale = Localizations.localeOf(context).toLanguageTag();
          final nextMilestone = NutritionConstants.streakMilestones.firstWhere(
            (milestone) => milestone > app.currentStreak,
            orElse: () => app.currentStreak + 7,
          );
          final milestoneProgress =
              (app.currentStreak / nextMilestone).clamp(0.0, 1.0);

          return Scaffold(
            appBar: AppBar(
              title: Text(
                  context.tr('Streak & diamonds', 'Chuỗi lửa & kim cương')),
              actions: [
                Padding(
                  padding: const EdgeInsets.only(right: 18),
                  child: Row(children: [
                    const Icon(Icons.diamond_rounded, color: Color(0xFF278CE8)),
                    const SizedBox(width: 5),
                    Text('${app.diamonds}',
                        style: const TextStyle(
                            color: Color(0xFF278CE8),
                            fontWeight: FontWeight.w800,
                            fontSize: 17)),
                  ]),
                )
              ],
            ),
            body: ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
              children: [
                _StreakHero(
                  streak: app.currentStreak,
                  todayTracked: app.loggedDays.contains(todayOnly),
                  longest: app.longestStreak,
                ),
                const SizedBox(height: 16),
                _SectionTitle(
                    context.tr('Your next milestone', 'Mốc tiếp theo')),
                _MilestoneCard(
                  streak: app.currentStreak,
                  target: nextMilestone,
                  reward: NutritionConstants
                          .streakMilestoneRewards[nextMilestone] ??
                      0,
                  progress: milestoneProgress,
                ),
                const SizedBox(height: 17),
                _SectionTitle(context.tr('This week', 'Tuần này')),
                _WeekActivity(
                  monday: monday,
                  loggedDays: app.streakDays,
                  locale: locale,
                ),
                const SizedBox(height: 17),
                _SectionTitle(context.tr(
                    'Today’s diamond chests', 'Rương kim cương hôm nay')),
                Text(
                  context.tr(
                    'Log breakfast, lunch or dinner to unlock a chest. Claim it to save your diamonds.',
                    'Ghi bữa sáng, trưa hoặc tối để mở rương. Nhấn nhận để lưu kim cương vào tài khoản trên thiết bị này.',
                  ),
                  style: TextStyle(color: p.textSecondary, height: 1.4),
                ),
                const SizedBox(height: 10),
                for (final chest in _chests)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 9),
                    child: _ChestCard(
                      title: context.tr(chest.title, chest.vietnamese),
                      subtitle: context.tr(chest.subtitle, chest.subtitleVi),
                      unlocked: app.chestUnlocked(todayOnly, chest.id),
                      claimed: app.chestClaimed(todayOnly, chest.id),
                      onClaim: () async {
                        final messenger = ScaffoldMessenger.of(context);
                        final lang = context.read<LanguageProvider>().code;
                        final successMsg = context.tr(
                          '5 diamonds added to your shop balance!',
                          'Đã nhận 5 kim cương!',
                        );
                        try {
                          final claimed =
                              await app.claimChest(todayOnly, chest.id);
                          if (claimed) {
                            messenger.showSnackBar(
                                SnackBar(content: Text(successMsg)));
                          }
                        } catch (error) {
                          messenger.showSnackBar(
                            SnackBar(
                              content: Text(
                                ApiException.userMessageFor(
                                  error,
                                  languageCode: lang,
                                ),
                              ),
                            ),
                          );
                        }
                      },
                    ),
                  ),
                const SizedBox(height: 12),
                _SectionTitle(context.tr('Streak shop', 'Cửa hàng chuỗi lửa')),
                _ShopCard(
                  inventory: app.streakFreezers,
                  balance: app.diamonds,
                  onBuy: () async {
                    final messenger = ScaffoldMessenger.of(context);
                    final lang = context.read<LanguageProvider>().code;
                    final boughtMsg = context.tr(
                      'Streak shield added to your inventory.',
                      'Đã thêm khiên bảo vệ vào kho.',
                    );
                    final limitMsg = context.tr(
                      'You can keep up to 2 shields.',
                      'Bạn có thể giữ tối đa 2 khiên.',
                    );
                    final balanceMsg = context.tr(
                      'You need 60 diamonds to get a shield.',
                      'Bạn cần 60 kim cương để đổi khiên.',
                    );
                    if (app.streakFreezers >= 2) {
                      messenger.showSnackBar(SnackBar(content: Text(limitMsg)));
                      return;
                    }
                    if (app.diamonds < 60) {
                      messenger
                          .showSnackBar(SnackBar(content: Text(balanceMsg)));
                      return;
                    }
                    try {
                      final bought = await app.buyStreakFreezer();
                      if (bought) {
                        messenger
                            .showSnackBar(SnackBar(content: Text(boughtMsg)));
                      }
                    } catch (error) {
                      messenger.showSnackBar(
                        SnackBar(
                          content: Text(
                            ApiException.userMessageFor(
                              error,
                              languageCode: lang,
                            ),
                          ),
                        ),
                      );
                    }
                  },
                ),
                const SizedBox(height: 10),
                Text(
                  context.tr(
                    'Rewards are synced to your account. A shield protects one missed day and is used automatically.',
                    'Phần thưởng được đồng bộ với tài khoản. Khiên bảo vệ một ngày bị lỡ và tự động được sử dụng.',
                  ),
                  style: TextStyle(
                      color: p.textSecondary, fontSize: 11, height: 1.35),
                ),
              ],
            ),
          );
        },
      );
}

const _chests = <({
  String id,
  String title,
  String vietnamese,
  String subtitle,
  String subtitleVi
})>[
  (
    id: 'morning',
    title: 'Morning Boost Chest',
    vietnamese: 'Rương năng lượng buổi sáng',
    subtitle: 'Log breakfast to unlock.',
    subtitleVi: 'Ghi bữa sáng để mở.'
  ),
  (
    id: 'midday',
    title: 'Midday Balance Chest',
    vietnamese: 'Rương cân bằng buổi trưa',
    subtitle: 'Log lunch or a snack to unlock.',
    subtitleVi: 'Ghi bữa trưa hoặc bữa phụ để mở.'
  ),
  (
    id: 'evening',
    title: 'Evening Energy Chest',
    vietnamese: 'Rương năng lượng buổi tối',
    subtitle: 'Log dinner to unlock.',
    subtitleVi: 'Ghi bữa tối để mở.'
  ),
];

class _StreakHero extends StatelessWidget {
  const _StreakHero(
      {required this.streak,
      required this.todayTracked,
      required this.longest});
  final int streak;
  final int longest;
  final bool todayTracked;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 15),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFFF0D8), Color(0xFFFFE3C5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(27),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text('$streak',
                    style: const TextStyle(
                        fontSize: 55,
                        height: 1,
                        color: Color(0xFFEC782C),
                        fontWeight: FontWeight.w900,
                        letterSpacing: -2)),
                Text(context.tr('day streak', 'ngày giữ lửa'),
                    style: const TextStyle(
                        fontSize: 20,
                        color: Color(0xFF69432F),
                        fontWeight: FontWeight.w800)),
              ])),
          const Icon(Icons.local_fire_department_rounded,
              size: 92, color: Color(0xFFFFA43A)),
        ]),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(20)),
          child: Row(children: [
            const Text('🍎', style: TextStyle(fontSize: 28)),
            const SizedBox(width: 10),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(
                      context.tr(
                          todayTracked
                              ? 'You logged food today — keep it going!'
                              : 'Track a food to keep your streak alive!',
                          todayTracked
                              ? 'Bạn đã ghi món hôm nay — tiếp tục nhé!'
                              : 'Ghi một món ăn để giữ chuỗi lửa nhé!'),
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 3),
                  Text(
                      context.tr(
                          todayTracked
                              ? 'Come back tomorrow for another flame.'
                              : 'One food entry a day keeps your flame glowing.',
                          todayTracked
                              ? 'Quay lại ngày mai để nối thêm một ngày.'
                              : 'Chỉ cần ghi một món mỗi ngày để duy trì chuỗi.'),
                      style: TextStyle(color: p.textSecondary, fontSize: 12)),
                ])),
          ]),
        ),
        const SizedBox(height: 11),
        Text(
            '${context.tr('Longest streak', 'Chuỗi dài nhất')}  ·  $longest ${context.tr('days', 'ngày')}',
            style: const TextStyle(
                color: Color(0xFF69432F), fontWeight: FontWeight.w700)),
      ]),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);
  final String title;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(2, 0, 2, 9),
        child: Text(title,
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontSize: 19, fontWeight: FontWeight.w800)),
      );
}

class _MilestoneCard extends StatelessWidget {
  const _MilestoneCard(
      {required this.streak,
      required this.target,
      required this.reward,
      required this.progress});
  final int streak;
  final int target;
  final int reward;
  final double progress;
  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: p.surface,
          borderRadius: BorderRadius.circular(23),
          border: Border.all(color: p.outline, width: 1.4)),
      child: Column(children: [
        Row(children: [
          Expanded(
              child: Text(
                  context.tr('$target day milestone', 'Mốc $target ngày'),
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w800))),
          Text('$streak/$target')
        ]),
        const SizedBox(height: 14),
        ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
                value: progress,
                minHeight: 12,
                color: const Color(0xFFFF9A34),
                backgroundColor: p.surfaceRaised)),
        const SizedBox(height: 7),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          for (final day in [0, (target / 2).round(), target])
            Text('$day',
                style: TextStyle(
                    color: p.textSecondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w700))
        ]),
        const SizedBox(height: 8),
        Row(children: [
          const Icon(Icons.diamond_rounded, color: Color(0xFF278CE8), size: 17),
          const SizedBox(width: 4),
          Text(
              context.tr('Reach $target days to earn $reward diamonds',
                  'Đạt $target ngày để nhận $reward kim cương'),
              style: TextStyle(
                  color: p.textSecondary,
                  fontSize: 11,
                  fontWeight: FontWeight.w600))
        ]),
      ]),
    );
  }
}

class _WeekActivity extends StatelessWidget {
  const _WeekActivity(
      {required this.monday, required this.loggedDays, required this.locale});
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
          border: Border.all(color: p.outline, width: 1.4)),
      child: Row(children: [
        for (var i = 0; i < 7; i++)
          Expanded(
              child: Column(children: [
            Text(DateFormat.E(locale).format(monday.add(Duration(days: i))),
                style: TextStyle(
                    fontSize: 11,
                    color: p.textSecondary,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: 9),
            Icon(Icons.local_fire_department_rounded,
                size: 26,
                color: loggedDays.contains(monday.add(Duration(days: i)))
                    ? const Color(0xFFFF8D2C)
                    : p.outline),
            const SizedBox(height: 3),
            Text('${monday.add(Duration(days: i)).day}',
                style: TextStyle(
                    fontSize: 11,
                    color: DateUtils.isSameDay(
                            monday.add(Duration(days: i)), today)
                        ? const Color(0xFFEC782C)
                        : p.textSecondary,
                    fontWeight: FontWeight.w700)),
          ]))
      ]),
    );
  }
}

class _ChestCard extends StatelessWidget {
  const _ChestCard(
      {required this.title,
      required this.subtitle,
      required this.unlocked,
      required this.claimed,
      required this.onClaim});
  final String title;
  final String subtitle;
  final bool unlocked;
  final bool claimed;
  final VoidCallback onClaim;
  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final ready = unlocked && !claimed;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
          color: p.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
              color: ready ? const Color(0xFF8CC5F1) : p.outline, width: 1.4),
          boxShadow: const [
            BoxShadow(
                color: Color(0x12000000), blurRadius: 4, offset: Offset(0, 3))
          ]),
      child: Row(children: [
        Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
                color: ready ? const Color(0xFFE1F1FF) : p.surfaceRaised,
                borderRadius: BorderRadius.circular(16)),
            child: Icon(
                ready ? Icons.card_giftcard_rounded : Icons.lock_rounded,
                color: ready ? const Color(0xFF268DEB) : p.textSecondary,
                size: 30)),
        const SizedBox(width: 12),
        Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title,
              style:
                  const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
          const SizedBox(height: 3),
          Text(
              claimed
                  ? context.tr('Claimed · 5 diamonds', 'Đã nhận · 5 kim cương')
                  : subtitle,
              style:
                  TextStyle(color: p.textSecondary, fontSize: 12, height: 1.3)),
          const SizedBox(height: 6),
          if (ready)
            InkWell(
                onTap: onClaim,
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.diamond_rounded,
                      size: 18, color: Color(0xFF278CE8)),
                  const SizedBox(width: 3),
                  Text(context.tr('Claim 5 diamonds', 'Nhận 5 kim cương'),
                      style: const TextStyle(
                          color: Color(0xFF1684E8),
                          fontWeight: FontWeight.w800))
                ]))
          else
            Text(
                claimed
                    ? context.tr('Collected', 'Đã thu thập')
                    : context.tr('Locked', 'Đang khóa'),
                style: TextStyle(
                    color: claimed ? const Color(0xFF2790E8) : p.textSecondary,
                    fontWeight: FontWeight.w700))
        ]))
      ]),
    );
  }
}

class _ShopCard extends StatelessWidget {
  const _ShopCard(
      {required this.inventory, required this.balance, required this.onBuy});
  final int inventory;
  final int balance;
  final VoidCallback onBuy;
  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
          color: p.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: p.outline, width: 1.4)),
      child: Row(children: [
        Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
                color: const Color(0xFFE3F0FF),
                borderRadius: BorderRadius.circular(16)),
            child: const Icon(Icons.shield_moon_rounded,
                color: Color(0xFF348DE5), size: 34)),
        const SizedBox(width: 12),
        Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(context.tr('Streak shield', 'Khiên giữ lửa'),
              style:
                  const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
          const SizedBox(height: 3),
          Text(
              context.tr('Protect your streak through one missed day.',
                  'Bảo vệ chuỗi lửa nếu bạn lỡ ghi món một ngày.'),
              style:
                  TextStyle(color: p.textSecondary, fontSize: 12, height: 1.3)),
          const SizedBox(height: 8),
          Row(children: [
            const Icon(Icons.diamond_rounded,
                size: 18, color: Color(0xFF278CE8)),
            Text(' 60   ·   ${context.tr('Owned', 'Đang có')} $inventory/2',
                style: const TextStyle(
                    color: Color(0xFF1684E8), fontWeight: FontWeight.w800))
          ])
        ])),
        const SizedBox(width: 6),
        FilledButton(
            onPressed: balance >= 60 && inventory < 2 ? onBuy : null,
            style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                backgroundColor: const Color(0xFF288FE8)),
            child: Text(context.tr('Get', 'Đổi'))),
      ]),
    );
  }
}
