import 'package:flutter/material.dart';

import '../../services/app_text.dart';
import '../../theme/app_theme.dart';
import 'settings_widgets.dart';

class SettingsProfileForm extends StatelessWidget {
  const SettingsProfileForm({
    super.key,
    required this.photoUrl,
    required this.firstName,
    required this.lastName,
    required this.city,
    required this.height,
    required this.sex,
    required this.diet,
    required this.units,
    required this.birthDate,
    required this.saving,
    required this.onPickAvatar,
    required this.onSexChanged,
    required this.onDietChanged,
    required this.onPickBirthDate,
    required this.onSave,
  });

  final String? photoUrl;
  final TextEditingController firstName;
  final TextEditingController lastName;
  final TextEditingController city;
  final TextEditingController height;
  final String sex;
  final String diet;
  final String units;
  final DateTime? birthDate;
  final bool saving;
  final VoidCallback onPickAvatar;
  final ValueChanged<String> onSexChanged;
  final ValueChanged<String> onDietChanged;
  final VoidCallback onPickBirthDate;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: Column(
            children: [
              GestureDetector(
                onTap: onPickAvatar,
                child: Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    SettingsAvatar(photoUrl: photoUrl),
                    CircleAvatar(
                      radius: 17,
                      backgroundColor: p.brand,
                      child: Icon(
                        Icons.camera_alt_rounded,
                        color: p.onBrand,
                        size: 17,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                context.tr('Upload profile photo', 'Tải ảnh đại diện lên'),
                style: TextStyle(color: p.brand, fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        SettingsTextField(
          controller: firstName,
          label: 'First Name',
          vi: 'Tên',
          icon: Icons.person_outline,
        ),
        SettingsTextField(
          controller: lastName,
          label: 'Last Name',
          vi: 'Họ',
          icon: Icons.person_outline,
        ),
        SettingsTextField(
          controller: city,
          label: 'City',
          vi: 'Thành phố',
          icon: Icons.location_city_outlined,
        ),
        SettingsDropdownField(
          label: 'Sex',
          vi: 'Giới tính',
          value: sex,
          choices: const {
            'female': 'Female',
            'male': 'Male',
            'unspecified': 'Prefer not to say',
          },
          onChanged: onSexChanged,
        ),
        SettingsDropdownField(
          label: 'Dietary Preference',
          vi: 'Chế độ ăn',
          value: diet,
          choices: const {
            'none': 'No preference',
            'vegetarian': 'Vegetarian',
            'vegan': 'Vegan',
            'gluten_free': 'Gluten free',
            'dairy_free': 'Dairy free',
          },
          onChanged: onDietChanged,
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.cake_outlined),
          title: Text(context.tr('Date of birth', 'Ngày sinh')),
          subtitle: Text(
            birthDate == null
                ? context.tr('Not set', 'Chưa chọn')
                : '${birthDate!.day}/${birthDate!.month}/${birthDate!.year}',
          ),
          trailing: const Icon(Icons.calendar_month_outlined),
          onTap: onPickBirthDate,
        ),
        SettingsTextField(
          controller: height,
          label: 'Height',
          vi: 'Chiều cao',
          icon: Icons.height,
          suffix: units == 'metric' ? 'cm' : 'in',
          numeric: true,
        ),
        const SizedBox(height: 10),
        SettingsSaveButton(saving: saving, onPressed: onSave),
      ],
    );
  }
}

class SettingsGoalsForm extends StatelessWidget {
  const SettingsGoalsForm({
    super.key,
    required this.goal,
    required this.activity,
    required this.weeklyGoal,
    required this.units,
    required this.weight,
    required this.targetWeight,
    required this.calories,
    required this.steps,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.saving,
    required this.onGoalChanged,
    required this.onActivityChanged,
    required this.onWeeklyGoalChanged,
    required this.onSave,
  });

  final String goal;
  final String activity;
  final String weeklyGoal;
  final String units;
  final TextEditingController weight;
  final TextEditingController targetWeight;
  final TextEditingController calories;
  final TextEditingController steps;
  final TextEditingController protein;
  final TextEditingController carbs;
  final TextEditingController fat;
  final bool saving;
  final ValueChanged<String> onGoalChanged;
  final ValueChanged<String> onActivityChanged;
  final ValueChanged<String> onWeeklyGoalChanged;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final weightUnit = units == 'metric' ? 'kg' : 'lb';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingsDropdownField(
          label: 'Goal',
          vi: 'Mục tiêu',
          value: goal,
          choices: const {
            'lose_weight': 'Lose weight',
            'eat_healthier': 'Eat healthier',
            'gain_weight': 'Gain weight',
            'build_muscle': 'Build muscle',
          },
          onChanged: onGoalChanged,
        ),
        SettingsTextField(
          controller: weight,
          label: 'Starting weight',
          vi: 'Cân nặng ban đầu',
          icon: Icons.monitor_weight_outlined,
          suffix: weightUnit,
          numeric: true,
        ),
        SettingsTextField(
          controller: targetWeight,
          label: 'Goal weight',
          vi: 'Cân nặng mục tiêu',
          icon: Icons.flag_outlined,
          suffix: weightUnit,
          numeric: true,
        ),
        SettingsDropdownField(
          label: 'Activity level',
          vi: 'Mức độ hoạt động',
          value: activity,
          choices: const {
            'sedentary': 'Sedentary',
            'light': 'Light',
            'moderate': 'Moderate',
            'active': 'Active',
            'very_active': 'Very active',
          },
          onChanged: onActivityChanged,
        ),
        SettingsDropdownField(
          label: 'Weekly goal',
          vi: 'Mục tiêu mỗi tuần',
          value: weeklyGoal,
          choices: const {
            'slow': 'Slow and steady',
            'moderate': 'Balanced',
            'fast': 'Ambitious',
          },
          onChanged: onWeeklyGoalChanged,
        ),
        SettingsTextField(
          controller: calories,
          label: 'Calorie Goal',
          vi: 'Mục tiêu calo',
          icon: Icons.local_fire_department_outlined,
          suffix: 'kcal',
          numeric: true,
        ),
        SettingsTextField(
          controller: steps,
          label: 'Steps',
          vi: 'Số bước',
          icon: Icons.directions_walk,
          suffix: 'steps',
          numeric: true,
        ),
        Text(
          context.tr('Nutrition Goals', 'Mục tiêu dinh dưỡng'),
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        SettingsTextField(
          controller: protein,
          label: 'Protein',
          vi: 'Chất đạm',
          icon: Icons.circle,
          suffix: 'g',
          numeric: true,
        ),
        SettingsTextField(
          controller: carbs,
          label: 'Carbs',
          vi: 'Tinh bột',
          icon: Icons.circle,
          suffix: 'g',
          numeric: true,
        ),
        SettingsTextField(
          controller: fat,
          label: 'Fat',
          vi: 'Chất béo',
          icon: Icons.circle,
          suffix: 'g',
          numeric: true,
        ),
        const SizedBox(height: 8),
        SettingsSaveButton(saving: saving, onPressed: onSave),
      ],
    );
  }
}

class SettingsSaveButton extends StatelessWidget {
  const SettingsSaveButton({
    super.key,
    required this.saving,
    required this.onPressed,
  });

  final bool saving;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 52,
        child: ElevatedButton.icon(
          onPressed: saving ? null : onPressed,
          icon: const Icon(Icons.check_rounded),
          label: Text(context.tr('Save changes', 'Lưu thay đổi')),
        ),
      );
}
