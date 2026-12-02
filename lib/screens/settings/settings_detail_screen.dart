import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../l10n/l10n.dart';
import '../../models/user_profile.dart';
import '../../providers/app_provider.dart';
import '../../services/auth_service.dart';
import '../../services/recipe_service.dart';
import '../../services/reminder_schedule.dart';
import '../../services/reminder_service.dart';
import '../../theme/app_theme.dart';
import 'settings_account_section.dart';
import 'settings_preferences_section.dart';
import 'settings_profile_goals_section.dart';
import 'settings_profile_helper.dart';
import 'settings_widgets.dart';

class SettingsDetailScreen extends StatefulWidget {
  const SettingsDetailScreen({super.key, required this.section});

  final String section;

  @override
  State<SettingsDetailScreen> createState() => _SettingsDetailScreenState();
}

class _SettingsDetailScreenState extends State<SettingsDetailScreen> {
  final _picker = ImagePicker();
  UserProfile? _profile;
  bool _loading = true;
  bool _saving = false;
  bool _reminders = false;
  bool _breakfastReminder = true;
  bool _lunchReminder = true;
  bool _dinnerReminder = true;
  ReminderPermissionStatus? _reminderPermission;
  String _units = 'metric';
  String _country = 'Vietnamese';
  List<String> _countries = [];

  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _city = TextEditingController();
  final _height = TextEditingController();
  final _weight = TextEditingController();
  final _targetWeight = TextEditingController();
  final _calories = TextEditingController();
  final _protein = TextEditingController();
  final _carbs = TextEditingController();
  final _fat = TextEditingController();
  final _steps = TextEditingController(text: '10000');

  String _sex = 'female';
  String _diet = 'none';
  String _goal = 'eat_healthier';
  String _activity = 'light';
  String _weeklyGoal = 'moderate';
  DateTime? _birthDate;

  bool get _needsAreas => widget.section == 'Food Database Country';

  bool get _needsProfile => const {
        'Profile',
        'My goals',
        'Units',
        'Food Database Country',
      }.contains(widget.section);

  bool get _needsPrefs => const {
        'Profile',
        'My goals',
        'Diary & Water Tracker',
        'Reminders',
        'Units',
        'Food Database Country',
      }.contains(widget.section);

  @override
  void initState() {
    super.initState();
    if (!_needsPrefs && !_needsProfile && !_needsAreas) {
      _loading = false;
    } else {
      _load();
    }
  }

  @override
  void dispose() {
    for (final c in [
      _firstName,
      _lastName,
      _city,
      _height,
      _weight,
      _targetWeight,
      _calories,
      _protein,
      _carbs,
      _fat,
      _steps,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _load() async {
    final recipeService = _needsAreas ? context.read<RecipeService>() : null;
    final authService = _needsProfile ? context.read<AuthService>() : null;
    final reminderService =
        widget.section == 'Reminders' ? context.read<ReminderService?>() : null;
    final prefs = await SharedPreferences.getInstance();
    _reminders = prefs.getBool('yakurtlife_reminders') ?? false;
    _breakfastReminder = prefs.getBool('yakurtlife_reminder_breakfast') ?? true;
    _lunchReminder = prefs.getBool('yakurtlife_reminder_lunch') ?? true;
    _dinnerReminder = prefs.getBool('yakurtlife_reminder_dinner') ?? true;
    if (reminderService != null) {
      final perm = await reminderService.checkPermission();
      _reminderPermission = perm;
      if (_reminders && perm != ReminderPermissionStatus.granted) {
        _reminders = false;
        await prefs.setBool('yakurtlife_reminders', false);
      }
    }
    _units = prefs.getString('yakurtlife_unit_system') ?? 'metric';
    _country = prefs.getString('yakurtlife_recipe_country') ?? 'Vietnamese';
    if (recipeService != null) {
      try {
        _countries = await recipeService.areas();
      } catch (_) {
        _countries = List<String>.of(SettingsProfileHelper.fallbackCountries);
      }
      if (!_countries.contains(_country)) {
        _countries.insert(0, _country);
      }
    }
    if (authService != null) {
      final isGuest = mounted && context.read<AppProvider>().isGuestMode;
      try {
        _profile = isGuest
            ? await authService.loadGuestProfile()
            : await authService.loadProfile();
      } catch (_) {}
      _fillProfile(_profile);
    }
    if (mounted) {
      setState(() => _loading = false);
    }
  }

  void _fillProfile(UserProfile? value) {
    if (value == null) {
      return;
    }
    SettingsProfileHelper.fillControllers(
      value,
      firstName: _firstName,
      lastName: _lastName,
      city: _city,
      height: _height,
      weight: _weight,
      targetWeight: _targetWeight,
      calories: _calories,
      protein: _protein,
      carbs: _carbs,
      fat: _fat,
      steps: _steps,
    );
    _sex = value.sex == 'unspecified' ? 'female' : value.sex;
    _diet = value.diet;
    _goal = value.goal;
    _activity = value.activity;
    _weeklyGoal = value.rate;
    _birthDate = value.birthDate;
    _units = value.unitSystem;
    _country = value.foodCountry;
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: p.background,
      appBar: AppBar(title: Text(settingsSectionTitle(l10n, widget.section))),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 36),
              children: [_buildSection(context)],
            ),
    );
  }

  Widget _buildSection(BuildContext context) {
    final l10n = context.l10n;
    switch (widget.section) {
      case 'Account':
        return const SettingsAccountSection();
      case 'Profile':
        return SettingsProfileForm(
          photoUrl: _profile?.photoUrl,
          firstName: _firstName,
          lastName: _lastName,
          city: _city,
          height: _height,
          sex: _sex,
          diet: _diet,
          units: _units,
          birthDate: _birthDate,
          saving: _saving,
          onPickAvatar: () => _pickAvatar(context),
          onSexChanged: (v) => setState(() => _sex = v),
          onDietChanged: (v) => setState(() => _diet = v),
          onPickBirthDate: () => _pickBirthDate(context),
          onSave: () => _saveProfile(context),
        );
      case 'My goals':
        return SettingsGoalsForm(
          goal: _goal,
          activity: _activity,
          weeklyGoal: _weeklyGoal,
          units: _units,
          weight: _weight,
          targetWeight: _targetWeight,
          calories: _calories,
          steps: _steps,
          protein: _protein,
          carbs: _carbs,
          fat: _fat,
          saving: _saving,
          onGoalChanged: (v) => setState(() => _goal = v),
          onActivityChanged: (v) => setState(() => _activity = v),
          onWeeklyGoalChanged: (v) => setState(() => _weeklyGoal = v),
          onSave: () => _saveProfile(context),
        );
      case 'Diary & Water Tracker':
        return SettingsDiarySection(
          units: _units,
          onEditWaterGoal: () =>
              showSettingsWaterGoalDialog(context, units: _units),
        );
      case 'Reminders':
        return SettingsRemindersSection(
          reminders: _reminders,
          breakfast: _breakfastReminder,
          lunch: _lunchReminder,
          dinner: _dinnerReminder,
          permissionStatus: _reminderPermission,
          onToggleAll: _toggleAllReminders,
          onToggleMeal: _toggleMealReminder,
        );
      case 'Units':
        return SettingsUnitsSection(
          units: _units,
          onChanged: (value) => _changeUnits(context, value),
        );
      case 'Food Database Country':
        return SettingsCountrySection(
          country: _country,
          countries: _countries,
          onChanged: (value) => _changeCountry(context, value),
        );
      case 'Language':
        return const SettingsLanguageSection();
      case 'Appearance':
        return const SettingsAppearanceSection();
      case 'Help & FAQ':
        return SettingsInfoCard(
          icon: Icons.help_outline,
          title: l10n.needHelp,
          subtitle: l10n.contactSupport,
        );
      default:
        return SettingsInfoCard(
          icon: Icons.eco_outlined,
          title: l10n.appName,
          subtitle: l10n.friendlyCompanion,
        );
    }
  }

  Future<void> _pickBirthDate(BuildContext context) async {
    final selected = await showDatePicker(
      context: context,
      initialDate: _birthDate ?? DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (selected != null && mounted) {
      setState(() => _birthDate = selected);
    }
  }

  Future<void> _toggleAllReminders(bool value) async {
    final reminderService = context.read<ReminderService?>();
    final l10n = context.l10n;
    if (value && reminderService != null) {
      final status = await reminderService.requestPermission();
      if (!mounted) {
        return;
      }
      if (status != ReminderPermissionStatus.granted) {
        setState(() {
          _reminders = false;
          _reminderPermission = status;
        });
        await reminderService.saveSettings(
          ReminderSettings(
            enabled: false,
            breakfast: _breakfastReminder,
            lunch: _lunchReminder,
            dinner: _dinnerReminder,
          ),
        );
        return;
      }
      _reminderPermission = status;
    }

    setState(() => _reminders = value);
    final settings = ReminderSettings(
      enabled: value,
      breakfast: _breakfastReminder,
      lunch: _lunchReminder,
      dinner: _dinnerReminder,
    );
    if (reminderService != null) {
      await reminderService.applySchedule(settings: settings, l10n: l10n);
    } else {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(ReminderSettings.masterPrefKey, value);
    }
  }

  Future<void> _toggleMealReminder(
    String mealKey,
    String prefKey,
    bool value,
  ) async {
    final reminderService = context.read<ReminderService?>();
    final l10n = context.l10n;
    setState(() {
      if (mealKey == 'Breakfast') {
        _breakfastReminder = value;
      } else if (mealKey == 'Lunch') {
        _lunchReminder = value;
      } else if (mealKey == 'Dinner') {
        _dinnerReminder = value;
      }
    });
    final settings = ReminderSettings(
      enabled: _reminders,
      breakfast: _breakfastReminder,
      lunch: _lunchReminder,
      dinner: _dinnerReminder,
    );
    if (reminderService != null) {
      await reminderService.applySchedule(settings: settings, l10n: l10n);
    } else {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(prefKey, value);
    }
  }

  Future<void> _changeUnits(BuildContext context, String value) async {
    SettingsProfileHelper.convertUnitControllers(
      targetSystem: value,
      height: _height,
      weight: _weight,
      targetWeight: _targetWeight,
    );
    setState(() => _units = value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('yakurtlife_unit_system', value);
    if (context.mounted) {
      await _saveProfile(context, showToast: false);
    }
  }

  Future<void> _changeCountry(BuildContext context, String value) async {
    setState(() => _country = value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('yakurtlife_recipe_country', value);
    if (context.mounted) {
      await _saveProfile(context, showToast: false);
    }
  }

  Future<void> _saveProfile(
    BuildContext context, {
    bool showToast = true,
  }) async {
    final l10n = context.l10n;
    final current = _profile;
    if (current == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.completeProfileFirst)),
      );
      return;
    }
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _saving = true);
    try {
      final profile = SettingsProfileHelper.buildUpdatedProfile(
        current: current,
        firstName: _firstName.text,
        lastName: _lastName.text,
        city: _city.text,
        birthDate: _birthDate,
        country: _country,
        units: _units,
        goal: _goal,
        weeklyGoal: _weeklyGoal,
        sex: _sex,
        activity: _activity,
        diet: _diet,
        heightText: _height.text,
        weightText: _weight.text,
        targetWeightText: _targetWeight.text,
        caloriesText: _calories.text,
        stepsText: _steps.text,
        proteinText: _protein.text,
        carbsText: _carbs.text,
        fatText: _fat.text,
      );
      await SettingsProfileHelper.persistProfile(
        context: context,
        profile: profile,
      );
      _profile = profile;
      if (mounted && showToast) {
        messenger.showSnackBar(SnackBar(content: Text(l10n.profileSaved)));
      }
    } catch (error) {
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(content: Text(L10nHelpers.apiError(l10n, error))),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  Future<void> _pickAvatar(BuildContext context) async {
    final auth = context.read<AuthService>();
    final isGuest = context.read<AppProvider>().isGuestMode;
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _saving = true);
    try {
      final updated = await SettingsProfileHelper.pickAndSaveAvatar(
        auth: auth,
        picker: _picker,
        current: _profile,
        isGuestMode: isGuest,
      );
      if (updated != null && mounted) {
        setState(() => _profile = updated);
      }
    } catch (error) {
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(content: Text(L10nHelpers.apiError(l10n, error))),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }
}
