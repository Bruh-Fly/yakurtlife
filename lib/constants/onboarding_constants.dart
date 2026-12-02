import 'package:flutter/material.dart';

class OnboardingChoiceOption {
  const OnboardingChoiceOption(this.value, this.title, this.detail, this.icon);

  final String value;
  final String title;
  final String detail;
  final IconData icon;
}

class OnboardingConstants {
  OnboardingConstants._();

  static const int totalPages = 15;

  static const List<OnboardingChoiceOption> goalOptions = [
    OnboardingChoiceOption(
      'lose_weight',
      'Giảm cân',
      'Giảm mỡ theo nhịp độ phù hợp',
      Icons.trending_down_rounded,
    ),
    OnboardingChoiceOption(
      'eat_healthier',
      'Duy trì cân nặng',
      'Ăn uống cân bằng mỗi ngày',
      Icons.balance_rounded,
    ),
    OnboardingChoiceOption(
      'gain_weight',
      'Tăng cân',
      'Tăng cân và khối lượng lành mạnh',
      Icons.trending_up_rounded,
    ),
  ];

  static const List<OnboardingChoiceOption> rateOptions = [
    OnboardingChoiceOption(
      'slow',
      'Từ từ',
      'Mức điều chỉnh nhỏ, dễ duy trì',
      Icons.spa_outlined,
    ),
    OnboardingChoiceOption(
      'moderate',
      'Ổn định',
      'Cân bằng giữa tiến độ và thói quen',
      Icons.directions_walk_outlined,
    ),
    OnboardingChoiceOption(
      'fast',
      'Nhanh hơn',
      'Mức điều chỉnh lớn hơn',
      Icons.bolt_outlined,
    ),
  ];

  static const List<OnboardingChoiceOption> sexOptions = [
    OnboardingChoiceOption(
      'female',
      'Nữ',
      'Dùng công thức sinh lý nữ',
      Icons.female_rounded,
    ),
    OnboardingChoiceOption(
      'male',
      'Nam',
      'Dùng công thức sinh lý nam',
      Icons.male_rounded,
    ),
  ];

  static const List<OnboardingChoiceOption> activityOptions = [
    OnboardingChoiceOption(
      'sedentary',
      'Ít vận động',
      'Ngồi nhiều, ít tập thể dục',
      Icons.weekend_outlined,
    ),
    OnboardingChoiceOption(
      'light',
      'Vận động nhẹ',
      'Tập khoảng 1–3 ngày mỗi tuần',
      Icons.directions_walk_outlined,
    ),
    OnboardingChoiceOption(
      'moderate',
      'Vừa phải',
      'Tập khoảng 3–5 ngày mỗi tuần',
      Icons.directions_bike_outlined,
    ),
    OnboardingChoiceOption(
      'active',
      'Năng động',
      'Tập cường độ cao 6–7 ngày mỗi tuần',
      Icons.fitness_center_outlined,
    ),
    OnboardingChoiceOption(
      'very_active',
      'Rất năng động',
      'Công việc thể lực và thường xuyên tập',
      Icons.bolt_outlined,
    ),
  ];

  static const List<OnboardingChoiceOption> dietOptions = [
    OnboardingChoiceOption(
      'none',
      'Không hạn chế',
      'Tôi ăn đa dạng thực phẩm',
      Icons.restaurant_menu_outlined,
    ),
    OnboardingChoiceOption(
      'vegetarian',
      'Ăn chay',
      'Không ăn thịt',
      Icons.eco_outlined,
    ),
    OnboardingChoiceOption(
      'vegan',
      'Thuần chay',
      'Không dùng sản phẩm động vật',
      Icons.spa_outlined,
    ),
    OnboardingChoiceOption(
      'gluten_free',
      'Không gluten',
      'Hạn chế lúa mì và gluten',
      Icons.grain_outlined,
    ),
    OnboardingChoiceOption(
      'dairy_free',
      'Không sữa',
      'Tránh sữa và sản phẩm từ sữa',
      Icons.water_drop_outlined,
    ),
  ];

  static const List<OnboardingChoiceOption> mealsOptions = [
    OnboardingChoiceOption(
      '2',
      '2 bữa',
      'Các bữa lớn hơn',
      Icons.looks_two_outlined,
    ),
    OnboardingChoiceOption(
      '3',
      '3 bữa',
      'Sáng, trưa và tối',
      Icons.looks_3_outlined,
    ),
    OnboardingChoiceOption(
      '4',
      '4 bữa',
      'Chia đều trong ngày',
      Icons.looks_4_outlined,
    ),
    OnboardingChoiceOption(
      '5',
      '5 bữa trở lên',
      'Nhiều bữa nhỏ',
      Icons.more_horiz_rounded,
    ),
  ];

  static const List<OnboardingChoiceOption> exerciseOptions = [
    OnboardingChoiceOption(
      'never',
      'Hiếm khi',
      'Chưa có lịch tập cố định',
      Icons.self_improvement_outlined,
    ),
    OnboardingChoiceOption(
      '1_2',
      '1–2 buổi',
      'Thỉnh thoảng vận động',
      Icons.looks_two_outlined,
    ),
    OnboardingChoiceOption(
      '3_4',
      '3–4 buổi',
      'Có lịch tập đều đặn',
      Icons.calendar_today_outlined,
    ),
    OnboardingChoiceOption(
      '5_plus',
      '5 buổi trở lên',
      'Tập luyện thường xuyên',
      Icons.bolt_outlined,
    ),
  ];

  static const List<OnboardingChoiceOption> sleepOptions = [
    OnboardingChoiceOption(
      'less_6',
      'Dưới 6 giờ',
      'Thường ngủ muộn hoặc ít ngủ',
      Icons.nights_stay_outlined,
    ),
    OnboardingChoiceOption(
      '6_7',
      '6–7 giờ',
      'Thời lượng ngủ vừa phải',
      Icons.bed_outlined,
    ),
    OnboardingChoiceOption(
      '7_8',
      '7–8 giờ',
      'Khoảng thời gian phổ biến',
      Icons.bedtime_outlined,
    ),
    OnboardingChoiceOption(
      '8_plus',
      'Trên 8 giờ',
      'Thời gian nghỉ ngơi dài hơn',
      Icons.hotel_outlined,
    ),
  ];
}
