import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_profile.dart';
import '../providers/app_provider.dart';
import '../providers/language_provider.dart';
import '../providers/lifestyle_provider.dart';
import '../services/api_client.dart';
import '../services/api_exception.dart';
import '../services/app_text.dart';
import '../services/auth_service.dart';
import '../services/recipe_service.dart';
import '../theme/app_theme.dart';
import 'subscription_screen.dart';
import 'welcome_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const _sections = <(String, String, IconData)>[
    ('Account', 'Tài khoản', Icons.lock_rounded),
    ('Profile', 'Hồ sơ', Icons.account_circle_rounded),
    ('My goals', 'Mục tiêu của tôi', Icons.flag_rounded),
    ('Diary & Water Tracker', 'Nhật ký & nước', Icons.menu_book_rounded),
    ('Reminders', 'Nhắc nhở', Icons.notifications_active_rounded),
    ('Units', 'Đơn vị', Icons.straighten_rounded),
    ('Food Database Country', 'Quốc gia công thức', Icons.public_rounded),
    ('Language', 'Ngôn ngữ', Icons.language_rounded),
    ('Help & FAQ', 'Trợ giúp & FAQ', Icons.help_rounded),
    ('About YakurtLife', 'Về YakurtLife', Icons.info_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      backgroundColor: p.background,
      appBar: AppBar(title: Text(context.tr('Settings', 'Cài đặt'))),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 32),
        itemCount: _sections.length,
        itemBuilder: (context, index) {
          final section = _sections[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Material(
              color: p.surface,
              borderRadius: BorderRadius.circular(18),
              child: ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 5),
                leading: Icon(section.$3, color: p.textPrimary, size: 23),
                title: Text(context.tr(section.$1, section.$2),
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600)),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => Navigator.push<void>(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                            _SettingsDetailScreen(section: section.$1))),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SettingsDetailScreen extends StatefulWidget {
  const _SettingsDetailScreen({required this.section});
  final String section;

  @override
  State<_SettingsDetailScreen> createState() => _SettingsDetailScreenState();
}

class _SettingsDetailScreenState extends State<_SettingsDetailScreen> {
  final _api = ApiClient();
  final _recipeService = RecipeService();
  final _picker = ImagePicker();
  UserProfile? _profile;
  bool _loading = true;
  bool _saving = false;
  bool _reminders = true;
  bool _breakfastReminder = true;
  bool _lunchReminder = true;
  bool _dinnerReminder = true;
  String _units = 'metric';
  String _country = 'Vietnamese';
  List<String> _countries = [];
  late final TextEditingController _firstName;
  late final TextEditingController _lastName;
  late final TextEditingController _city;
  late final TextEditingController _height;
  late final TextEditingController _weight;
  late final TextEditingController _targetWeight;
  late final TextEditingController _calories;
  late final TextEditingController _protein;
  late final TextEditingController _carbs;
  late final TextEditingController _fat;
  late final TextEditingController _steps;
  String _sex = 'female';
  String _diet = 'none';
  String _goal = 'eat_healthier';
  String _activity = 'light';
  String _weeklyGoal = 'moderate';
  DateTime? _birthDate;

  @override
  void initState() {
    super.initState();
    _firstName = TextEditingController();
    _lastName = TextEditingController();
    _city = TextEditingController();
    _height = TextEditingController();
    _weight = TextEditingController();
    _targetWeight = TextEditingController();
    _calories = TextEditingController();
    _protein = TextEditingController();
    _carbs = TextEditingController();
    _fat = TextEditingController();
    _steps = TextEditingController(text: '10000');
    _load();
  }

  @override
  void dispose() {
    _firstName.dispose();
    _lastName.dispose();
    _city.dispose();
    _height.dispose();
    _weight.dispose();
    _targetWeight.dispose();
    _calories.dispose();
    _protein.dispose();
    _carbs.dispose();
    _fat.dispose();
    _steps.dispose();
    _recipeService.close();
    super.dispose();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    _reminders = prefs.getBool('yakurtlife_reminders') ?? true;
    _breakfastReminder = prefs.getBool('yakurtlife_reminder_breakfast') ?? true;
    _lunchReminder = prefs.getBool('yakurtlife_reminder_lunch') ?? true;
    _dinnerReminder = prefs.getBool('yakurtlife_reminder_dinner') ?? true;
    _units = prefs.getString('yakurtlife_unit_system') ?? 'metric';
    _country = prefs.getString('yakurtlife_recipe_country') ?? 'Vietnamese';
    try {
      _countries = await _recipeService.areas();
    } catch (_) {
      _countries = [
        'Vietnamese',
        'American',
        'British',
        'Chinese',
        'French',
        'Indian',
        'Italian',
        'Japanese',
        'Mexican',
        'Thai'
      ];
    }
    if (!_countries.contains(_country)) _countries.insert(0, _country);
    try {
      _profile = await AuthService().loadProfile();
    } catch (_) {}
    _fillProfile(_profile);
    if (mounted) setState(() => _loading = false);
  }

  void _fillProfile(UserProfile? value) {
    if (value == null) return;
    _firstName.text = value.firstName;
    _lastName.text = value.lastName;
    _city.text = value.city;
    _height.text = value.height == 0
        ? ''
        : (value.unitSystem == 'imperial' ? value.height / 2.54 : value.height)
            .toStringAsFixed(0);
    _weight.text = value.weight == 0
        ? ''
        : (value.unitSystem == 'imperial'
                ? value.weight / 0.453592
                : value.weight)
            .toStringAsFixed(1);
    _targetWeight.text = value.targetWeight == 0
        ? ''
        : (value.unitSystem == 'imperial'
                ? value.targetWeight / 0.453592
                : value.targetWeight)
            .toStringAsFixed(1);
    _calories.text = '${value.dailyCalories}';
    _protein.text = '${value.proteinGoal.round()}';
    _carbs.text = '${value.carbsGoal.round()}';
    _fat.text = '${value.fatGoal.round()}';
    _steps.text = '${value.stepsGoal}';
    _sex = value.sex == 'unspecified' ? 'female' : value.sex;
    _diet = value.diet;
    _goal = value.goal;
    _activity = value.activity;
    _weeklyGoal = value.rate;
    _birthDate = value.birthDate;
    _units = value.unitSystem;
    _country = value.foodCountry;
  }

  String get _englishTitle => widget.section;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      backgroundColor: p.background,
      appBar: AppBar(
          title: Text(context.tr(_englishTitle, _vietnamese(_englishTitle)))),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 36),
              children: _sectionContent(context)),
    );
  }

  List<Widget> _sectionContent(BuildContext context) {
    switch (widget.section) {
      case 'Account':
        return _accountContent(context);
      case 'Profile':
        return _profileContent(context);
      case 'My goals':
        return _goalsContent(context);
      case 'Diary & Water Tracker':
        return _diaryContent(context);
      case 'Reminders':
        return _reminderContent(context);
      case 'Units':
        return _unitsContent(context);
      case 'Food Database Country':
        return _countryContent(context);
      case 'Language':
        return _languageContent(context);
      case 'Help & FAQ':
        return [
          _infoCard(context, Icons.help_outline, 'Need help?',
              'Contact support at support@yakurtlife.com.')
        ];
      default:
        return [
          _infoCard(context, Icons.eco_outlined, 'YakurtLife',
              'Your friendly nutrition companion.')
        ];
    }
  }

  List<Widget> _accountContent(BuildContext context) => [
        FutureBuilder(
          future: AuthService().currentUser,
          builder: (context, snapshot) {
            final account = snapshot.data;
            return Column(children: [
              _valueCard(context, 'User ID', account?.id ?? 'Loading…',
                  Icons.badge_outlined,
                  selectable: true),
              const SizedBox(height: 10),
              _valueCard(context, 'Email address',
                  account?.email ?? 'Not signed in', Icons.email_outlined),
            ]);
          },
        ),
        const SizedBox(height: 10),
        _actionCard(
            context,
            'Subscription',
            'Manage your YakurtLife Pro plan',
            Icons.workspace_premium_rounded,
            () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const SubscriptionScreen()))),
        const SizedBox(height: 10),
        _actionCard(context, 'Reset', 'Remove tracked data and start again',
            Icons.restart_alt_rounded, () => _confirmReset(context),
            destructive: true),
        const SizedBox(height: 10),
        _actionCard(
            context,
            'Log out',
            'Sign out of this account on this device',
            Icons.logout_rounded,
            () => _signOut(context)),
        const SizedBox(height: 10),
        _actionCard(
            context,
            'Delete account',
            'Permanently remove your account and data',
            Icons.delete_forever_rounded,
            () => _confirmDelete(context),
            destructive: true),
      ];

  List<Widget> _profileContent(BuildContext context) => [
        Center(
            child: Column(children: [
          GestureDetector(
              onTap: () => _pickAvatar(context),
              child: Stack(alignment: Alignment.bottomRight, children: [
                _avatar(_profile?.photoUrl),
                CircleAvatar(
                    radius: 17,
                    backgroundColor: context.palette.brand,
                    child: Icon(Icons.camera_alt_rounded,
                        color: context.palette.onBrand, size: 17)),
              ])),
          const SizedBox(height: 8),
          Text(context.tr('Upload profile photo', 'Tải ảnh đại diện lên'),
              style: TextStyle(
                  color: context.palette.brand, fontWeight: FontWeight.w700)),
        ])),
        const SizedBox(height: 20),
        _textField(
            context, _firstName, 'First Name', 'Tên', Icons.person_outline),
        _textField(context, _lastName, 'Last Name', 'Họ', Icons.person_outline),
        _textField(
            context, _city, 'City', 'Thành phố', Icons.location_city_outlined),
        _dropdown(
            context,
            'Sex',
            'Giới tính',
            _sex,
            const {
              'female': 'Female',
              'male': 'Male',
              'unspecified': 'Prefer not to say'
            },
            (v) => setState(() => _sex = v)),
        _dropdown(
            context,
            'Dietary Preference',
            'Chế độ ăn',
            _diet,
            const {
              'none': 'No preference',
              'vegetarian': 'Vegetarian',
              'vegan': 'Vegan',
              'gluten_free': 'Gluten free',
              'dairy_free': 'Dairy free'
            },
            (v) => setState(() => _diet = v)),
        _dateField(context),
        _textField(context, _height, 'Height', 'Chiều cao', Icons.height,
            suffix: _units == 'metric' ? 'cm' : 'in', numeric: true),
        const SizedBox(height: 10),
        _saveButton(context),
      ];

  List<Widget> _goalsContent(BuildContext context) => [
        _dropdown(
            context,
            'Goal',
            'Mục tiêu',
            _goal,
            const {
              'lose_weight': 'Lose weight',
              'eat_healthier': 'Eat healthier',
              'gain_weight': 'Gain weight',
              'build_muscle': 'Build muscle'
            },
            (v) => setState(() => _goal = v)),
        _textField(context, _weight, 'Starting weight', 'Cân nặng ban đầu',
            Icons.monitor_weight_outlined,
            suffix: _units == 'metric' ? 'kg' : 'lb', numeric: true),
        _textField(context, _targetWeight, 'Goal weight', 'Cân nặng mục tiêu',
            Icons.flag_outlined,
            suffix: _units == 'metric' ? 'kg' : 'lb', numeric: true),
        _dropdown(
            context,
            'Activity level',
            'Mức độ hoạt động',
            _activity,
            const {
              'sedentary': 'Sedentary',
              'light': 'Light',
              'moderate': 'Moderate',
              'active': 'Active',
              'very_active': 'Very active'
            },
            (v) => setState(() => _activity = v)),
        _dropdown(
            context,
            'Weekly goal',
            'Mục tiêu mỗi tuần',
            _weeklyGoal,
            const {
              'slow': 'Slow and steady',
              'moderate': 'Balanced',
              'fast': 'Ambitious'
            },
            (v) => setState(() => _weeklyGoal = v)),
        _textField(context, _calories, 'Calorie Goal', 'Mục tiêu calo',
            Icons.local_fire_department_outlined,
            suffix: 'kcal', numeric: true),
        _textField(context, _steps, 'Steps', 'Số bước', Icons.directions_walk,
            suffix: 'steps', numeric: true),
        Text(context.tr('Nutrition Goals', 'Mục tiêu dinh dưỡng'),
            style: Theme.of(context).textTheme.titleMedium),
        _textField(context, _protein, 'Protein', 'Chất đạm', Icons.circle,
            suffix: 'g', numeric: true),
        _textField(context, _carbs, 'Carbs', 'Tinh bột', Icons.circle,
            suffix: 'g', numeric: true),
        _textField(context, _fat, 'Fat', 'Chất béo', Icons.circle,
            suffix: 'g', numeric: true),
        const SizedBox(height: 8),
        _saveButton(context),
      ];

  List<Widget> _diaryContent(BuildContext context) => [
        Consumer<AppProvider>(
            builder: (context, app, _) => _valueCard(
                context,
                'Daily calorie goal',
                '${app.calorieGoal} kcal',
                Icons.local_fire_department_outlined)),
        const SizedBox(height: 10),
        Consumer<LifestyleProvider>(
            builder: (context, life, _) => _valueCard(
                context,
                'Water goal',
                _units == 'metric'
                    ? '${life.waterGoalMl} ml · ${life.waterCupsGoal} cups'
                    : '${(life.waterGoalMl / 29.5735).round()} fl oz',
                Icons.water_drop_outlined)),
        const SizedBox(height: 18),
        _actionCard(context, 'Water goal', 'Change your daily hydration target',
            Icons.water_drop_rounded, () => _editWaterGoal(context)),
        const SizedBox(height: 10),
        _actionCard(context, 'Diary', 'Meal history and daily nutrition totals',
            Icons.menu_book_rounded, () => Navigator.pop(context)),
      ];

  List<Widget> _reminderContent(BuildContext context) => [
        SwitchListTile(
          title: Text(context.tr('Reminders enabled', 'Bật nhắc nhở')),
          subtitle: Text(context.tr('Choose the meals you want to remember',
              'Chọn bữa ăn bạn muốn được nhắc')),
          value: _reminders,
          onChanged: (value) async {
            setState(() => _reminders = value);
            final p = await SharedPreferences.getInstance();
            await p.setBool('yakurtlife_reminders', value);
          },
        ),
        for (final entry in [
          ('Breakfast', _breakfastReminder, 'yakurtlife_reminder_breakfast'),
          ('Lunch', _lunchReminder, 'yakurtlife_reminder_lunch'),
          ('Dinner', _dinnerReminder, 'yakurtlife_reminder_dinner')
        ])
          CheckboxListTile(
              title: Text(context.tr(entry.$1, _vietnamese(entry.$1))),
              value: entry.$2,
              onChanged: !_reminders
                  ? null
                  : (value) async {
                      final p = await SharedPreferences.getInstance();
                      await p.setBool(entry.$3, value ?? true);
                      setState(() {
                        if (entry.$1 == 'Breakfast') {
                          _breakfastReminder = value ?? true;
                        }
                        if (entry.$1 == 'Lunch') _lunchReminder = value ?? true;
                        if (entry.$1 == 'Dinner') {
                          _dinnerReminder = value ?? true;
                        }
                      });
                    }),
        _infoCard(context, Icons.notifications_none, 'Reminder schedule',
            'Notification scheduling is not enabled in this app build yet.'),
      ];

  List<Widget> _unitsContent(BuildContext context) => [
        RadioGroup<String>(
          groupValue: _units,
          onChanged: (value) async {
            if (value == null || value == _units) return;
            _convertUnitFields(value);
            setState(() => _units = value);
            final p = await SharedPreferences.getInstance();
            await p.setString('yakurtlife_unit_system', value);
            if (!context.mounted) return;
            await _saveProfile(context, showToast: false);
          },
          child: Column(
            children: [
              for (final entry in const [
                ('metric', 'Metric · kg, cm, ml'),
                ('imperial', 'Imperial · lb, in, fl oz')
              ])
                RadioListTile<String>(
                  title: Text(entry.$2),
                  value: entry.$1,
                ),
            ],
          ),
        ),
      ];

  List<Widget> _countryContent(BuildContext context) => [
        Text(
            context.tr('Choose the recipe database country used in Discover.',
                'Chọn quốc gia dùng làm nguồn công thức trong mục Khám phá.'),
            style: TextStyle(color: context.palette.textSecondary)),
        const SizedBox(height: 10),
        RadioGroup<String>(
          groupValue: _country,
          onChanged: (value) async {
            if (value == null) return;
            setState(() => _country = value);
            final p = await SharedPreferences.getInstance();
            await p.setString('yakurtlife_recipe_country', value);
            if (!context.mounted) return;
            await _saveProfile(context, showToast: false);
          },
          child: Column(
            children: [
              for (final country in _countries)
                RadioListTile<String>(
                  title: Text(_countryName(context, country)),
                  value: country,
                ),
            ],
          ),
        ),
      ];

  List<Widget> _languageContent(BuildContext context) => [
        Consumer<LanguageProvider>(
          builder: (context, language, _) => RadioGroup<String>(
            groupValue: language.code,
            onChanged: (value) {
              if (value != null) {
                language.setLanguage(value);
              }
            },
            child: Column(
              children: [
                for (final option in LanguageProvider.options)
                  RadioListTile<String>(
                    title: Text(option.nativeName),
                    subtitle: Text(option.name),
                    value: option.code,
                  ),
              ],
            ),
          ),
        ),
      ];

  Widget _textField(BuildContext context, TextEditingController controller,
          String label, String vi, IconData icon,
          {String? suffix,
          bool numeric = false,
          ValueChanged<String>? onSavedValue}) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: TextField(
            controller: controller,
            keyboardType: numeric
                ? const TextInputType.numberWithOptions(decimal: true)
                : TextInputType.text,
            decoration: InputDecoration(
                labelText: context.tr(label, vi),
                prefixIcon: Icon(icon, size: 19),
                suffixText: suffix,
                filled: true,
                fillColor: context.palette.surface,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none)),
            onChanged: onSavedValue),
      );

  Widget _dropdown(BuildContext context, String label, String vi, String value,
          Map<String, String> choices, ValueChanged<String> changed) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: DropdownButtonFormField<String>(
            initialValue:
                choices.containsKey(value) ? value : choices.keys.first,
            decoration: InputDecoration(
                labelText: context.tr(label, vi),
                filled: true,
                fillColor: context.palette.surface,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none)),
            items: [
              for (final entry in choices.entries)
                DropdownMenuItem(
                    value: entry.key,
                    child:
                        Text(context.tr(entry.value, _vietnamese(entry.value))))
            ],
            onChanged: (value) {
              if (value != null) changed(value);
            }),
      );

  Widget _dateField(BuildContext context) => ListTile(
        contentPadding: EdgeInsets.zero,
        leading: const Icon(Icons.cake_outlined),
        title: Text(context.tr('Date of birth', 'Ngày sinh')),
        subtitle: Text(_birthDate == null
            ? context.tr('Not set', 'Chưa chọn')
            : '${_birthDate!.day}/${_birthDate!.month}/${_birthDate!.year}'),
        trailing: const Icon(Icons.calendar_month_outlined),
        onTap: () async {
          final selected = await showDatePicker(
              context: context,
              initialDate: _birthDate ?? DateTime(2000),
              firstDate: DateTime(1900),
              lastDate: DateTime.now());
          if (selected != null) setState(() => _birthDate = selected);
        },
      );

  Widget _saveButton(BuildContext context) => SizedBox(
      height: 52,
      child: ElevatedButton.icon(
          onPressed: _saving ? null : () => _saveProfile(context),
          icon: const Icon(Icons.check_rounded),
          label: Text(context.tr('Save changes', 'Lưu thay đổi'))));

  Future<void> _saveProfile(BuildContext context,
      {bool showToast = true}) async {
    final current = _profile;
    if (current == null) {
      _toast(
          context, 'Complete your profile first.', 'Hãy hoàn tất hồ sơ trước.');
      return;
    }
    setState(() => _saving = true);
    try {
      final heightFallback = _units == 'imperial'
          ? _displayHeight(current.height)
          : current.height;
      final weightFallback = _units == 'imperial'
          ? _displayWeight(current.weight)
          : current.weight;
      final height = _number(_height.text, heightFallback) *
          (_units == 'imperial' ? 2.54 : 1.0);
      final weight = _number(_weight.text, weightFallback) *
          (_units == 'imperial' ? 0.453592 : 1.0);
      final target = _number(
              _targetWeight.text,
              _units == 'imperial'
                  ? _displayWeight(current.targetWeight)
                  : current.targetWeight) *
          (_units == 'imperial' ? 0.453592 : 1.0);
      final calories = int.tryParse(_calories.text) ?? current.dailyCalories;
      final macros = {
        'protein': _number(_protein.text, current.proteinGoal),
        'carbs': _number(_carbs.text, current.carbsGoal),
        'fat': _number(_fat.text, current.fatGoal)
      };
      final stepsGoal =
          (int.tryParse(_steps.text) ?? current.stepsGoal).clamp(1000, 50000);
      final profile = UserProfile(
          uid: current.uid,
          name: '${_firstName.text.trim()} ${_lastName.text.trim()}'
                  .trim()
                  .isEmpty
              ? current.name
              : '${_firstName.text.trim()} ${_lastName.text.trim()}'.trim(),
          firstName: _firstName.text.trim(),
          lastName: _lastName.text.trim(),
          city: _city.text.trim(),
          birthDate: _birthDate,
          foodCountry: _country,
          unitSystem: _units,
          stepsGoal: stepsGoal,
          goal: _goal,
          rate: _weeklyGoal,
          sex: _sex,
          age: _birthDate == null ? current.age : _ageFromDate(_birthDate!),
          height: height,
          weight: weight,
          targetWeight: target,
          activity: _activity,
          diet: _diet,
          mealsPerDay: current.mealsPerDay,
          exercise: current.exercise,
          sleep: current.sleep,
          dailyCalories: calories,
          proteinGoal: macros['protein']!,
          carbsGoal: macros['carbs']!,
          fatGoal: macros['fat']!,
          email: current.email,
          photoUrl: current.photoUrl,
          createdAt: current.createdAt);
      final app = context.read<AppProvider>();
      final life = context.read<LifestyleProvider>();
      await AuthService().saveProfile(profile);
      _profile = profile;
      await app.updateCalorieGoal(calories);
      await app.updateMacroGoals(
          protein: macros['protein']!,
          carbs: macros['carbs']!,
          fat: macros['fat']!);
      await life.configureMeasurements(
          weight: weight,
          targetWeight: target,
          height: height,
          age: profile.age,
          sex: _sex,
          activity: _activity,
          goal: _goal,
          rate: _weeklyGoal);
      await life.setStepGoal(profile.stepsGoal);
      if (mounted && context.mounted && showToast) {
        _toast(context, 'Profile saved.', 'Đã lưu hồ sơ.');
      }
    } catch (error) {
      if (mounted && context.mounted) {
        final lang = context.read<LanguageProvider>().code;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ApiException.userMessageFor(error, languageCode: lang),
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _pickAvatar(BuildContext context) async {
    final lang = context.read<LanguageProvider>().code;
    final messenger = ScaffoldMessenger.of(context);
    final picked = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 78,
        maxWidth: 512,
        maxHeight: 512);
    if (picked == null || !mounted) return;
    setState(() => _saving = true);
    try {
      final bytes = await FlutterImageCompress.compressWithFile(picked.path,
          minWidth: 384,
          minHeight: 384,
          quality: 68,
          format: CompressFormat.jpeg);
      if (bytes == null || bytes.length > 150000) {
        throw Exception('Image must be smaller than 150 KB.');
      }
      final profile = _profile;
      if (profile == null) throw Exception('Profile is not available.');
      final photo = 'data:image/jpeg;base64,${base64Encode(bytes)}';
      final updated = UserProfile(
          uid: profile.uid,
          name: profile.name,
          firstName: profile.firstName,
          lastName: profile.lastName,
          city: profile.city,
          birthDate: profile.birthDate,
          foodCountry: profile.foodCountry,
          unitSystem: profile.unitSystem,
          stepsGoal: profile.stepsGoal,
          goal: profile.goal,
          rate: profile.rate,
          sex: profile.sex,
          age: profile.age,
          height: profile.height,
          weight: profile.weight,
          targetWeight: profile.targetWeight,
          activity: profile.activity,
          diet: profile.diet,
          mealsPerDay: profile.mealsPerDay,
          exercise: profile.exercise,
          sleep: profile.sleep,
          dailyCalories: profile.dailyCalories,
          proteinGoal: profile.proteinGoal,
          carbsGoal: profile.carbsGoal,
          fatGoal: profile.fatGoal,
          email: profile.email,
          photoUrl: photo,
          createdAt: profile.createdAt);
      await AuthService().saveProfile(updated);
      if (mounted) setState(() => _profile = updated);
    } catch (error) {
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              ApiException.userMessageFor(error, languageCode: lang),
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Widget _avatar(String? photo) {
    ImageProvider? image;
    if (photo != null &&
        photo.startsWith('data:image/') &&
        photo.contains(',')) {
      try {
        image =
            MemoryImage(base64Decode(photo.substring(photo.indexOf(',') + 1)));
      } catch (_) {}
    } else if (photo != null && photo.isNotEmpty) {
      image = NetworkImage(photo);
    }
    return CircleAvatar(
        radius: 48,
        backgroundColor: context.palette.brandSoft,
        backgroundImage: image,
        child: image == null
            ? Icon(Icons.person_rounded, size: 44, color: context.palette.brand)
            : null);
  }

  Future<void> _editWaterGoal(BuildContext context) async {
    final life = context.read<LifestyleProvider>();
    final isMetric = _units == 'metric';
    final controller = TextEditingController(
        text:
            '${isMetric ? life.waterGoalMl : (life.waterGoalMl / 29.5735).round()}');
    try {
      final value = await showDialog<int>(
        context: context,
        builder: (dialog) => AlertDialog(
          title: Text(context.tr(
              isMetric ? 'Water goal (ml)' : 'Water goal (fl oz)',
              isMetric ? 'Mục tiêu nước (ml)' : 'Mục tiêu nước (fl oz)')),
          content: TextField(
              controller: controller, keyboardType: TextInputType.number),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(dialog),
                child: Text(context.tr('Cancel', 'Hủy'))),
            TextButton(
                onPressed: () =>
                    Navigator.pop(dialog, int.tryParse(controller.text)),
                child: Text(context.tr('Save', 'Lưu'))),
          ],
        ),
      );
      if (value != null) {
        await life.setWaterGoal(isMetric ? value : (value * 29.5735).round());
      }
    } finally {
      controller.dispose();
    }
  }

  void _convertUnitFields(String targetSystem) {
    final metricToImperial = targetSystem == 'imperial';
    final height = double.tryParse(_height.text.replaceAll(',', '.'));
    final weight = double.tryParse(_weight.text.replaceAll(',', '.'));
    final target = double.tryParse(_targetWeight.text.replaceAll(',', '.'));
    if (height != null) {
      _height.text =
          (metricToImperial ? height / 2.54 : height * 2.54).toStringAsFixed(1);
    }
    if (weight != null) {
      _weight.text = (metricToImperial ? weight / 0.453592 : weight * 0.453592)
          .toStringAsFixed(1);
    }
    if (target != null) {
      _targetWeight.text =
          (metricToImperial ? target / 0.453592 : target * 0.453592)
              .toStringAsFixed(1);
    }
  }

  Future<void> _confirmReset(BuildContext context) async {
    final confirmed = await _confirm(context, 'Reset account data?',
        'This removes your profile, meal diary, weight history, rewards, and scan usage. Your account and subscription stay active.',
        danger: true);
    if (!confirmed || !context.mounted) return;
    try {
      final app = context.read<AppProvider>();
      final life = context.read<LifestyleProvider>();
      await _api.resetAccountData();
      await AuthService().clearCachedProfile();
      await app.clearForSignOut();
      await life.clearForSignOut();
      if (!context.mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute<void>(builder: (_) => const WelcomeScreen()),
          (_) => false);
    } catch (error) {
      if (context.mounted) {
        final lang = context.read<LanguageProvider>().code;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ApiException.userMessageFor(error, languageCode: lang),
            ),
          ),
        );
      }
    }
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await _confirm(context, 'Delete your account?',
        'This permanently removes the account and all its data.',
        danger: true);
    if (!confirmed || !context.mounted) return;
    try {
      await AuthService().deleteAccount();
      if (!context.mounted) return;
      await context.read<AppProvider>().clearForSignOut();
      if (!context.mounted) return;
      await context.read<LifestyleProvider>().clearForSignOut();
      if (context.mounted) {
        Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute<void>(builder: (_) => const WelcomeScreen()),
            (_) => false);
      }
    } catch (error) {
      if (context.mounted) {
        final lang = context.read<LanguageProvider>().code;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ApiException.userMessageFor(error, languageCode: lang),
            ),
          ),
        );
      }
    }
  }

  Future<void> _signOut(BuildContext context) async {
    final app = context.read<AppProvider>();
    final life = context.read<LifestyleProvider>();
    await app.clearForSignOut();
    await life.clearForSignOut();
    await AuthService().signOut();
    if (context.mounted) {
      Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute<void>(builder: (_) => const WelcomeScreen()),
          (_) => false);
    }
  }

  Future<bool> _confirm(BuildContext context, String title, String message,
          {bool danger = false}) async =>
      await showDialog<bool>(
          context: context,
          builder: (dialog) => AlertDialog(
                  title: Text(context.tr(title, _vietnamese(title))),
                  content: Text(context.tr(message, message)),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(dialog, false),
                        child: Text(context.tr('Cancel', 'Hủy'))),
                    TextButton(
                        onPressed: () => Navigator.pop(dialog, true),
                        child: Text(context.tr('Confirm', 'Xác nhận'),
                            style: TextStyle(
                                color: danger
                                    ? context.palette.error
                                    : context.palette.brand)))
                  ])) ??
      false;

  Widget _valueCard(
          BuildContext context, String title, String value, IconData icon,
          {bool selectable = false}) =>
      Card(
          child: ListTile(
              leading: Icon(icon, color: context.palette.brand),
              title: Text(context.tr(title, _vietnamese(title))),
              subtitle: selectable ? SelectableText(value) : Text(value)));

  Widget _actionCard(BuildContext context, String title, String subtitle,
          IconData icon, VoidCallback action, {bool destructive = false}) =>
      Card(
          child: ListTile(
              leading: Icon(icon,
                  color: destructive
                      ? context.palette.error
                      : context.palette.brand),
              title: Text(context.tr(title, _vietnamese(title)),
                  style: destructive
                      ? TextStyle(color: context.palette.error)
                      : null),
              subtitle: Text(context.tr(subtitle, _vietnamese(subtitle))),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: action));

  Widget _infoCard(
          BuildContext context, IconData icon, String title, String subtitle) =>
      Card(
          child: ListTile(
              leading: Icon(icon, color: context.palette.brand),
              title: Text(context.tr(title, _vietnamese(title))),
              subtitle: Text(context.tr(subtitle, _vietnamese(subtitle)))));

  void _toast(BuildContext context, String en, String vi) =>
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.tr(en, vi))));
  static double _number(String value, double fallback) =>
      double.tryParse(value.replaceAll(',', '.')) ?? fallback;
  static double _displayHeight(double value) => value == 0 ? 0 : value / 2.54;
  static double _displayWeight(double value) =>
      value == 0 ? 0 : value / 0.453592;
  static int _ageFromDate(DateTime date) {
    final now = DateTime.now();
    final hadBirthday = now.month > date.month ||
        (now.month == date.month && now.day >= date.day);
    return now.year - date.year - (hadBirthday ? 0 : 1);
  }

  static String _countryName(BuildContext context, String name) =>
      name == 'Vietnamese' ? context.tr(name, 'Việt Nam') : name;
  static String _vietnamese(String text) =>
      const {
        'Account': 'Tài khoản',
        'Profile': 'Hồ sơ',
        'My goals': 'Mục tiêu của tôi',
        'Diary & Water Tracker': 'Nhật ký & nước',
        'Reminders': 'Nhắc nhở',
        'Units': 'Đơn vị',
        'Food Database Country': 'Quốc gia công thức',
        'Language': 'Ngôn ngữ',
        'Help & FAQ': 'Trợ giúp & FAQ',
        'About YakurtLife': 'Về YakurtLife',
        'Breakfast': 'Bữa sáng',
        'Lunch': 'Bữa trưa',
        'Dinner': 'Bữa tối',
        'Metric': 'Hệ mét',
        'Female': 'Nữ',
        'Male': 'Nam',
        'No preference': 'Không yêu cầu',
        'Vegetarian': 'Ăn chay',
        'Vegan': 'Thuần chay',
        'Gluten free': 'Không gluten',
        'Dairy free': 'Không sữa'
      }[text] ??
      text;
}
