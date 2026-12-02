import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';
import 'onboarding_plan_cards.dart';

class OnboardingPlanResult extends StatefulWidget {
  const OnboardingPlanResult({
    super.key,
    required this.name,
    required this.goal,
    required this.rate,
    required this.calories,
    required this.hitSafetyFloor,
    required this.clampedToMaintenance,
    required this.floorCalories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.meals,
    required this.onSignIn,
  });

  final String name;
  final String goal;
  final String rate;
  final int calories;
  final bool hitSafetyFloor;
  final bool clampedToMaintenance;
  final int floorCalories;
  final double protein;
  final double carbs;
  final double fat;
  final int meals;
  final Future<void> Function() onSignIn;

  @override
  State<OnboardingPlanResult> createState() => _OnboardingPlanResultState();
}

class _OnboardingPlanResultState extends State<OnboardingPlanResult>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..forward();
  late final Animation<int> _count = IntTween(begin: 0, end: widget.calories)
      .animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
  bool _signingIn = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final meals = _mealLabels(widget.meals);
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(22, 25, 22, 20),
            children: [
              Text(
                'KẾ HOẠCH CỦA BẠN',
                style: TextStyle(
                  color: p.textSecondary,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${widget.name}, kế hoạch đã sẵn sàng',
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(fontSize: 25),
              ),
              const SizedBox(height: 6),
              Text(
                '${_goalName(widget.goal)} · Nhịp độ ${_rateName(widget.rate).toLowerCase()}',
                style: TextStyle(color: p.textSecondary, fontSize: 12),
              ),
              const SizedBox(height: 23),
              OnboardingCalorieHeroCard(count: _count),
              const SizedBox(height: 18),
              Text(
                'MỤC TIÊU DINH DƯỠNG',
                style: TextStyle(
                  color: p.textSecondary,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 9),
              Row(
                children: [
                  Expanded(
                    child: OnboardingMacroTarget(
                      name: 'Protein',
                      value: widget.protein,
                      color: p.protein,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OnboardingMacroTarget(
                      name: 'Carbs',
                      value: widget.carbs,
                      color: p.carbs,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OnboardingMacroTarget(
                      name: 'Fat',
                      value: widget.fat,
                      color: p.fat,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              OnboardingMealSplitCard(
                meals: meals,
                totalCalories: widget.calories,
              ),
              const SizedBox(height: 12),
              if (widget.hitSafetyFloor) ...[
                OnboardingSafetyNotice(
                  clampedToMaintenance: widget.clampedToMaintenance,
                  floorCalories: widget.floorCalories,
                ),
                const SizedBox(height: 12),
              ],
              Text(
                'Đây là mức ước tính ban đầu. Hãy điều chỉnh theo cảm nhận và hướng dẫn chuyên môn khi cần.',
                style: TextStyle(
                  color: p.textSecondary,
                  fontSize: 10,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        OnboardingSignInFooter(signingIn: _signingIn, onTap: _signIn),
      ],
    );
  }

  Future<void> _signIn() async {
    setState(() => _signingIn = true);
    try {
      await widget.onSignIn();
    } finally {
      if (mounted) {
        setState(() => _signingIn = false);
      }
    }
  }

  List<String> _mealLabels(int count) => switch (count) {
        2 => ['Bữa sáng', 'Bữa tối'],
        4 => ['Bữa sáng', 'Bữa trưa', 'Bữa phụ', 'Bữa tối'],
        5 => [
            'Bữa sáng',
            'Bữa phụ sáng',
            'Bữa trưa',
            'Bữa phụ chiều',
            'Bữa tối'
          ],
        _ => ['Bữa sáng', 'Bữa trưa', 'Bữa tối'],
      };

  String _goalName(String goal) => switch (goal) {
        'lose_weight' => 'Giảm cân',
        'gain_weight' => 'Tăng cân',
        'build_muscle' => 'Tăng cơ',
        _ => 'Duy trì cân nặng',
      };

  String _rateName(String rate) => switch (rate) {
        'slow' => 'từ từ',
        'fast' => 'nhanh hơn',
        _ => 'ổn định',
      };
}
