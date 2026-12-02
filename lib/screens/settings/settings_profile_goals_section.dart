import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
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
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: Column(
            children: [
              GestureDetector(
                onTap: onPickAvatar,
                child: Stack(
                  alignment: AlignmentDirectional.bottomEnd,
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
                l10n.uploadProfilePhoto,
                style: TextStyle(color: p.brand, fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        SettingsTextField(
          controller: firstName,
          label: l10n.firstName,
          icon: Icons.person_outline,
        ),
        SettingsTextField(
          controller: lastName,
          label: l10n.lastName,
          icon: Icons.person_outline,
        ),
        SettingsTextField(
          controller: city,
          label: l10n.city,
          icon: Icons.location_city_outlined,
        ),
        SettingsDropdownField(
          label: l10n.sex,
          value: sex,
          choices: {
            'female': l10n.female,
            'male': l10n.male,
            'unspecified': l10n.preferNotToSay,
          },
          onChanged: onSexChanged,
        ),
        SettingsDropdownField(
          label: l10n.dietaryPreference,
          value: diet,
          choices: {
            'none': l10n.noPreference,
            'vegetarian': l10n.vegetarian,
            'vegan': l10n.vegan,
            'gluten_free': l10n.glutenFree,
            'dairy_free': l10n.dairyFree,
          },
          onChanged: onDietChanged,
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.cake_outlined),
          title: Text(l10n.dateOfBirth),
          subtitle: Text(
            birthDate == null
                ? l10n.notSet
                : L10nHelpers.formatShortDate(context, birthDate!),
          ),
          trailing: const Icon(Icons.calendar_month_outlined),
          onTap: onPickBirthDate,
        ),
        SettingsTextField(
          controller: height,
          label: l10n.height,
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
    final l10n = context.l10n;
    final weightUnit = units == 'metric' ? 'kg' : 'lb';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingsDropdownField(
          label: l10n.goal,
          value: goal,
          choices: {
            'lose_weight': l10n.loseWeight,
            'eat_healthier': l10n.eatHealthier,
            'gain_weight': l10n.gainWeight,
            'build_muscle': l10n.buildMuscle,
          },
          onChanged: onGoalChanged,
        ),
        SettingsTextField(
          controller: weight,
          label: l10n.startingWeight,
          icon: Icons.monitor_weight_outlined,
          suffix: weightUnit,
          numeric: true,
        ),
        SettingsTextField(
          controller: targetWeight,
          label: l10n.goalWeight,
          icon: Icons.flag_outlined,
          suffix: weightUnit,
          numeric: true,
        ),
        SettingsDropdownField(
          label: l10n.activityLevel,
          value: activity,
          choices: {
            'sedentary': l10n.sedentary,
            'light': l10n.light,
            'moderate': l10n.moderate,
            'active': l10n.active,
            'very_active': l10n.veryActive,
          },
          onChanged: onActivityChanged,
        ),
        SettingsDropdownField(
          label: l10n.weeklyGoal,
          value: weeklyGoal,
          choices: {
            'slow': l10n.slowAndSteady,
            'moderate': l10n.balanced,
            'fast': l10n.ambitious,
          },
          onChanged: onWeeklyGoalChanged,
        ),
        SettingsTextField(
          controller: calories,
          label: l10n.calorieGoal,
          icon: Icons.local_fire_department_outlined,
          suffix: l10n.kcal,
          numeric: true,
        ),
        SettingsTextField(
          controller: steps,
          label: l10n.stepsLabel,
          icon: Icons.directions_walk,
          suffix: l10n.stepsUnit,
          numeric: true,
        ),
        Text(
          l10n.nutritionGoals,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        SettingsTextField(
          controller: protein,
          label: l10n.protein,
          icon: Icons.circle,
          suffix: 'g',
          numeric: true,
        ),
        SettingsTextField(
          controller: carbs,
          label: l10n.carbs,
          icon: Icons.circle,
          suffix: 'g',
          numeric: true,
        ),
        SettingsTextField(
          controller: fat,
          label: l10n.fat,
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
          label: Text(context.l10n.saveChanges),
        ),
      );
}
