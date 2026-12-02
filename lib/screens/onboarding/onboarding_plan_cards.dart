import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';

class OnboardingCalorieHeroCard extends StatelessWidget {
  const OnboardingCalorieHeroCard({super.key, required this.count});

  final Animation<int> count;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 21, 20, 19),
      decoration: BoxDecoration(
        color: p.brand,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'MỤC TIÊU NĂNG LƯỢNG',
            style: TextStyle(
              color: p.onBrand.withValues(alpha: .75),
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 9),
          AnimatedBuilder(
            animation: count,
            builder: (_, __) => Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${count.value}',
                  style: TextStyle(
                    color: p.onBrand,
                    fontSize: 48,
                    fontWeight: FontWeight.w700,
                    height: 1,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
                const SizedBox(width: 8),
                Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: Text(
                    'kcal / ngày',
                    style: TextStyle(
                      color: p.onBrand.withValues(alpha: .75),
                      fontSize: 12,
                    ),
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

class OnboardingMealSplitCard extends StatelessWidget {
  const OnboardingMealSplitCard({
    super.key,
    required this.meals,
    required this.totalCalories,
  });

  final List<String> meals;
  final int totalCalories;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Gợi ý chia bữa',
            style: TextStyle(
              color: p.textPrimary,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          for (final entry in meals.asMap().entries)
            Padding(
              padding: EdgeInsets.only(
                bottom: entry.key == meals.length - 1 ? 0 : 10,
              ),
              child: Row(
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration:
                        BoxDecoration(color: p.brand, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      entry.value,
                      style: TextStyle(color: p.textSecondary, fontSize: 12),
                    ),
                  ),
                  Text(
                    '~${(totalCalories / meals.length).round()} kcal',
                    style: TextStyle(
                      color: p.textPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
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

class OnboardingSafetyNotice extends StatelessWidget {
  const OnboardingSafetyNotice({
    super.key,
    required this.clampedToMaintenance,
    required this.floorCalories,
  });

  final bool clampedToMaintenance;
  final int floorCalories;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: p.brandSoft,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.health_and_safety_outlined, color: p.brand, size: 18),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              clampedToMaintenance
                  ? 'Mức calo mục tiêu được giữ ở mức duy trì để đảm bảo an toàn sức khỏe.'
                  : 'Mục tiêu đã được giữ ở sàn an toàn tối thiểu ($floorCalories kcal/ngày) để tránh thiếu hụt năng lượng quá mức.',
              style: TextStyle(color: p.textPrimary, fontSize: 12, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}

class OnboardingSignInFooter extends StatelessWidget {
  const OnboardingSignInFooter({
    super.key,
    required this.signingIn,
    required this.onTap,
  });

  final bool signingIn;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 9, 20, 13),
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: signingIn ? null : onTap,
                child: signingIn
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.g_mobiledata_rounded, size: 24),
                          SizedBox(width: 8),
                          Text('Tiếp tục với Google'),
                        ],
                      ),
              ),
            ),
            const SizedBox(height: 7),
            Text(
              'Đăng nhập để lưu hồ sơ và đồng bộ nhật ký.',
              style: TextStyle(color: p.textSecondary, fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }
}

class OnboardingMacroTarget extends StatelessWidget {
  const OnboardingMacroTarget({
    super.key,
    required this.name,
    required this.value,
    required this.color,
  });

  final String name;
  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 10),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(height: 10),
          Text(
            '${value.round()}g',
            style: TextStyle(
              color: p.textPrimary,
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(name, style: TextStyle(color: p.textSecondary, fontSize: 10)),
        ],
      ),
    );
  }
}
