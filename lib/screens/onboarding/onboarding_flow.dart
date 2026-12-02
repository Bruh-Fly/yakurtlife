import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../constants/onboarding_constants.dart';
import '../../models/user_profile.dart';
import '../../providers/app_provider.dart';
import '../../providers/lifestyle_provider.dart';
import '../../services/api_exception.dart';
import '../../services/auth_service.dart';
import '../../theme/app_theme.dart';
import '../main_screen.dart';
import 'onboarding_header.dart';
import 'onboarding_plan_result.dart';
import 'onboarding_questions.dart';

class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({super.key});

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  final _pageController = PageController();
  final _nameController = TextEditingController();
  int _page = 0;

  String _goal = '';
  String _rate = '';
  String _sex = '';
  String _name = '';
  int _age = 25;
  double _height = 165;
  double _weight = 65;
  double _target = 60;
  String _activity = '';
  String _diet = '';
  int _meals = 3;
  String _exercise = '';
  String _sleep = '';
  int _calories = 0;
  CalorieTargetResult? _calorieTarget;
  double _protein = 0;
  double _carbs = 0;
  double _fat = 0;

  @override
  void dispose() {
    _pageController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void _next() {
    if (_page < OnboardingConstants.totalPages - 1) {
      HapticFeedback.selectionClick();
      _pageController.nextPage(
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _back() {
    if (_page > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
      );
    } else {
      Navigator.maybePop(context);
    }
  }

  void _computeCalories() {
    final target = UserProfile.calculateCalorieTarget(
      sex: _sex,
      weight: _weight,
      height: _height,
      age: _age,
      activity: _activity,
      goal: _goal,
      rate: _rate,
    );
    _calorieTarget = target;
    _calories = target.calories;
    final macros = UserProfile.calculateMacros(_calories, _goal);
    _protein = macros['protein']!;
    _carbs = macros['carbs']!;
    _fat = macros['fat']!;
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final pages = _buildPages();
    return Scaffold(
      backgroundColor: p.background,
      body: SafeArea(
        child: Column(
          children: [
            if (_page < OnboardingConstants.totalPages - 1)
              OnboardingHeader(
                page: _page,
                total: OnboardingConstants.totalPages - 1,
                onBack: _back,
              ),
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (value) => setState(() => _page = value),
                children: pages,
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildPages() => [
        OnboardingChoiceQuestion(
          eyebrow: 'MỤC TIÊU',
          icon: Icons.flag_outlined,
          title: 'Bạn muốn hướng tới điều gì?',
          subtitle: 'Chúng tôi sẽ cá nhân hóa kế hoạch theo mục tiêu của bạn.',
          selected: _goal,
          options: OnboardingConstants.goalOptions,
          onSelect: (value) => setState(() => _goal = value),
          onNext: _next,
        ),
        OnboardingChoiceQuestion(
          eyebrow: 'NHỊP ĐỘ',
          icon: Icons.speed_outlined,
          title: 'Bạn muốn thay đổi với tốc độ nào?',
          subtitle: 'Ước tính chỉ là điểm khởi đầu, bạn có thể điều chỉnh sau.',
          selected: _rate,
          options: OnboardingConstants.rateOptions,
          onSelect: (value) => setState(() => _rate = value),
          onNext: _next,
        ),
        OnboardingChoiceQuestion(
          eyebrow: 'THÔNG TIN CƠ THỂ',
          icon: Icons.person_outline_rounded,
          title: 'Giới tính của bạn là gì?',
          subtitle:
              'Thông tin này giúp ước tính nhu cầu năng lượng phù hợp hơn.',
          selected: _sex,
          options: OnboardingConstants.sexOptions,
          onSelect: (value) => setState(() => _sex = value),
          onNext: _next,
        ),
        OnboardingNameQuestion(
          controller: _nameController,
          onChanged: (value) => setState(() => _name = value),
          onNext: _next,
        ),
        OnboardingWelcomeStep(name: _name, onNext: _next),
        OnboardingSliderQuestion(
          eyebrow: 'THÔNG TIN CƠ THỂ',
          icon: Icons.cake_outlined,
          title: 'Bạn bao nhiêu tuổi?',
          subtitle: 'Tuổi ảnh hưởng đến mức năng lượng cơ thể sử dụng.',
          value: _age.toDouble(),
          min: 10,
          max: 80,
          divisions: 70,
          unit: 'tuổi',
          format: (value) => value.toInt().toString(),
          onChanged: (value) => setState(() => _age = value.toInt()),
          onNext: _next,
        ),
        OnboardingSliderQuestion(
          eyebrow: 'THÔNG TIN CƠ THỂ',
          icon: Icons.height_rounded,
          title: 'Chiều cao của bạn?',
          subtitle: 'Điều chỉnh để chọn số đo gần nhất.',
          value: _height,
          min: 140,
          max: 220,
          divisions: 80,
          unit: 'cm',
          format: (value) => value.toInt().toString(),
          onChanged: (value) => setState(() => _height = value),
          onNext: _next,
        ),
        OnboardingSliderQuestion(
          eyebrow: 'THÔNG TIN CƠ THỂ',
          icon: Icons.monitor_weight_outlined,
          title: 'Cân nặng hiện tại?',
          subtitle: 'Dùng làm mốc ban đầu để theo dõi tiến trình.',
          value: _weight,
          min: 30,
          max: 200,
          divisions: 170,
          unit: 'kg',
          format: (value) => value.toStringAsFixed(1),
          onChanged: (value) => setState(() => _weight = value),
          onNext: _next,
        ),
        OnboardingSliderQuestion(
          eyebrow: 'MỤC TIÊU CỦA BẠN',
          icon: Icons.flag_circle_outlined,
          title: 'Cân nặng mục tiêu?',
          subtitle: 'Bạn có thể thay đổi mục tiêu bất cứ lúc nào.',
          value: _target,
          min: 30,
          max: 200,
          divisions: 170,
          unit: 'kg',
          format: (value) => value.toStringAsFixed(1),
          onChanged: (value) => setState(() => _target = value),
          onNext: _next,
        ),
        OnboardingChoiceQuestion(
          eyebrow: 'VẬN ĐỘNG',
          icon: Icons.directions_run_outlined,
          title: 'Mức độ vận động thường ngày?',
          subtitle: 'Hãy chọn mức gần nhất với lịch sinh hoạt của bạn.',
          selected: _activity,
          options: OnboardingConstants.activityOptions,
          onSelect: (value) => setState(() => _activity = value),
          onNext: _next,
        ),
        OnboardingChoiceQuestion(
          eyebrow: 'THÓI QUEN ĂN UỐNG',
          icon: Icons.restaurant_outlined,
          title: 'Bạn có chế độ ăn đặc biệt?',
          subtitle: 'Chọn lựa chọn phù hợp nhất với bạn.',
          selected: _diet,
          options: OnboardingConstants.dietOptions,
          onSelect: (value) => setState(() => _diet = value),
          onNext: _next,
        ),
        OnboardingChoiceQuestion(
          eyebrow: 'LỊCH ĂN',
          icon: Icons.restaurant_menu_outlined,
          title: 'Bạn thường ăn mấy bữa một ngày?',
          subtitle: 'Kế hoạch sẽ chia mục tiêu calo theo số bữa này.',
          selected: '$_meals',
          options: OnboardingConstants.mealsOptions,
          onSelect: (value) => setState(() => _meals = int.parse(value)),
          onNext: _next,
        ),
        OnboardingChoiceQuestion(
          eyebrow: 'VẬN ĐỘNG',
          icon: Icons.fitness_center_outlined,
          title: 'Bạn tập thể dục thường xuyên thế nào?',
          subtitle: 'Tính trung bình trong một tuần.',
          selected: _exercise,
          options: OnboardingConstants.exerciseOptions,
          onSelect: (value) => setState(() => _exercise = value),
          onNext: _next,
        ),
        OnboardingChoiceQuestion(
          eyebrow: 'PHỤC HỒI',
          icon: Icons.bedtime_outlined,
          title: 'Bạn thường ngủ bao lâu?',
          subtitle: 'Giấc ngủ góp phần vào quá trình phục hồi.',
          selected: _sleep,
          options: OnboardingConstants.sleepOptions,
          onSelect: (value) {
            setState(() => _sleep = value);
            _computeCalories();
          },
          onNext: _next,
        ),
        OnboardingPlanResult(
          name: _name,
          goal: _goal,
          rate: _rate,
          calories: _calories,
          hitSafetyFloor: _calorieTarget?.hitSafetyFloor ?? false,
          clampedToMaintenance: _calorieTarget?.clampedToMaintenance ?? false,
          floorCalories: _calorieTarget?.floorCalories ?? 1200,
          protein: _protein,
          carbs: _carbs,
          fat: _fat,
          meals: _meals,
          onSignIn: _onSignIn,
        ),
      ];

  Future<void> _onSignIn() async {
    final auth = context.read<AuthService>();
    final provider = context.read<AppProvider>();
    final lifestyle = context.read<LifestyleProvider>();
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    final account = await auth.signInWithGoogle();
    if (!mounted) {
      return;
    }
    if (account == null) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(auth.lastSignInError ?? 'Đăng nhập thất bại. Thử lại.'),
          duration: const Duration(seconds: 8),
        ),
      );
      return;
    }

    try {
      final existing = await auth.loadProfile();
      if (existing != null) {
        await _applyProfile(existing, provider, lifestyle);
      } else {
        final profile = UserProfile(
          uid: account.id,
          name: _name,
          goal: _goal,
          rate: _rate,
          sex: _sex,
          age: _age,
          height: _height,
          weight: _weight,
          targetWeight: _target,
          activity: _activity,
          diet: _diet,
          mealsPerDay: _meals,
          exercise: _exercise,
          sleep: _sleep,
          dailyCalories: _calories,
          proteinGoal: _protein,
          carbsGoal: _carbs,
          fatGoal: _fat,
          email: account.email,
          photoUrl: account.photoUrl,
          createdAt: DateTime.now(),
        );
        await auth.saveProfile(profile);
        await _applyProfile(profile, provider, lifestyle);
      }
      if (!mounted) {
        return;
      }
      navigator.pushAndRemoveUntil(
        MaterialPageRoute<void>(builder: (_) => const MainScreen()),
        (_) => false,
      );
    } catch (error) {
      if (!mounted) {
        return;
      }
      messenger.showSnackBar(
        SnackBar(content: Text(ApiException.userMessageFor(error))),
      );
    }
  }

  Future<void> _applyProfile(
    UserProfile profile,
    AppProvider provider,
    LifestyleProvider lifestyle,
  ) async {
    await lifestyle.configureMeasurements(
      weight: profile.weight,
      targetWeight: profile.targetWeight,
      height: profile.height,
      age: profile.age,
      sex: profile.sex,
      activity: profile.activity,
      goal: profile.goal,
      rate: profile.rate,
    );
    await provider.updateCalorieGoal(profile.dailyCalories);
    await provider.updateMacroGoals(
      protein: profile.proteinGoal,
      carbs: profile.carbsGoal,
      fat: profile.fatGoal,
    );
    await provider.loadAccountDataFromBackend();
  }
}
