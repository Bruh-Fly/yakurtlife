import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../providers/app_provider.dart';
import '../providers/language_provider.dart';
import '../providers/lifestyle_provider.dart';
import '../services/api_client.dart';
import '../services/auth_service.dart';
import 'welcome_screen.dart';
import '../services/app_text.dart';
import '../theme/app_theme.dart';
import 'subscription_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _reminders = true;
  String _units = 'Metric (kg, cm)';
  Map<String, dynamic>? _usage;
  bool _usageLoading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) setState(() => _reminders = prefs.getBool('caloai_reminders') ?? true);
    await _loadUsage();
  }

  Future<void> _loadUsage() async {
    try {
      final usage = await ApiClient().getUsage();
      if (mounted) setState(() { _usage = usage; _usageLoading = false; });
    } catch (_) {
      if (mounted) setState(() { _usage = null; _usageLoading = false; });
    }
  }

  Future<void> _saveReminder(bool value) async {
    setState(() => _reminders = value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('caloai_reminders', value);
  }

  Future<void> _chooseUnits() async {
    final value = await showModalBottomSheet<String>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          for (final option in [
            context.tr('Metric (kg, cm)', 'Hệ mét (kg, cm)'),
            context.tr('Imperial (lb, ft)', 'Hệ Anh (lb, ft)')
          ])
            ListTile(
                title: Text(option), onTap: () => Navigator.pop(ctx, option)),
        ]),
      ),
    );
    if (value != null) setState(() => _units = value);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      backgroundColor: p.background,
      appBar: AppBar(title: Text(context.tr('Settings', 'Cài đặt'))),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Text(context.tr('Preferences', 'Tùy chọn'),
            style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 10),
        _card(p, Consumer<LanguageProvider>(builder: (context, language, _) {
          final selected = LanguageProvider.options
              .firstWhere((option) => option.code == language.code);
          return ListTile(
            leading: const Icon(Icons.language),
            title: Text(context.tr('Language', 'Ngôn ngữ')),
            subtitle: Text(selected.nativeName),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _chooseLanguage(language),
          );
        })),
        const SizedBox(height: 10),
        _card(
            p,
            SwitchListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 14),
              title: Text(context.tr('Daily reminders', 'Nhắc nhở hằng ngày')),
              subtitle: Text(context.tr('Meal and hydration reminders',
                  'Nhắc ghi bữa ăn và uống nước')),
              value: _reminders,
              activeColor: p.brand,
              onChanged: _saveReminder,
            )),
        const SizedBox(height: 10),
        _card(
            p,
            ListTile(
              title: Text(context.tr('Units', 'Đơn vị')),
              subtitle: Text(_units),
              trailing: const Icon(Icons.chevron_right),
              onTap: _chooseUnits,
            )),
        const SizedBox(height: 24),
        Text(context.tr('Account & privacy', 'Tài khoản & quyền riêng tư'),
            style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 10),
        _card(
          p,
          ListTile(
            leading: Icon(Icons.workspace_premium_rounded, color: p.brand),
            title: Text(context.tr('YakurtLife Pro', 'YakurtLife Pro')),
            subtitle: Text(context.tr(
              'More AI food scans for \$2/month',
              'Tăng lượt phân tích AI với giá \$2/tháng',
            )),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SubscriptionScreen()),
            ),
          ),
        ),
        const SizedBox(height: 10),
        _card(
          p,
          ListTile(
            leading: const Icon(Icons.auto_awesome),
            title: Text(context.tr('AI food scans today', 'Lượt phân tích món hôm nay')),
            subtitle: Text(
              _usageLoading
                  ? context.tr('Loading usage…', 'Đang tải lượt dùng…')
                  : _usage == null
                      ? context.tr(
                          'Usage is temporarily unavailable',
                          'Tạm thời chưa tải được lượt dùng',
                        )
                      : context.tr(
                          '${_usage!['analyses_used']} of ${_usage!['analyses_limit']} scans used; resets at midnight Vietnam time',
                          'Đã dùng ${_usage!['analyses_used']}/${_usage!['analyses_limit']} lượt; làm mới lúc 0 giờ Việt Nam',
                        ),
            ),
            trailing: IconButton(
              tooltip: context.tr('Refresh', 'Tải lại'),
              icon: const Icon(Icons.refresh),
              onPressed: _loadUsage,
            ),
          ),
        ),
        const SizedBox(height: 10),
        _card(
            p,
            ListTile(
              leading: const Icon(Icons.lock_outline),
              title: Text(context.tr('Privacy', 'Quyền riêng tư')),
              subtitle: Text(context.tr(
                  'Your health and meal data is linked to your account.',
                  'Dữ liệu sức khỏe và bữa ăn được liên kết với tài khoản của bạn.')),
              onTap: _showPrivacy,
            )),
        const SizedBox(height: 10),
        _card(
          p,
          ListTile(
            leading: Icon(Icons.delete_forever_outlined, color: p.error),
            title: Text(context.tr('Delete account and data', 'Xóa tài khoản và dữ liệu'),
                style: TextStyle(color: p.error)),
            subtitle: Text(context.tr(
                'Permanently remove your YakurtLife account',
                'Xóa vĩnh viễn tài khoản YakurtLife của bạn')),
            onTap: _confirmDeleteAccount,
          ),
        ),
        const SizedBox(height: 10),
        _card(
            p,
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: Text(context.tr('About YakurtLife', 'Về YakurtLife')),
              subtitle: Text(context.tr(
                  'Nutrition estimates are informational.',
                  'Thông tin dinh dưỡng chỉ mang tính ước tính.')),
              onTap: () => showAboutDialog(
                context: context,
                applicationName: 'YakurtLife',
                applicationVersion: '1.0.0',
                children: [
                  Text(context.tr('Track meals, calories and nutrition goals.',
                      'Theo dõi bữa ăn, calo và mục tiêu dinh dưỡng.'))
                ],
              ),
            )),
      ]),
    );
  }

  Future<void> _chooseLanguage(LanguageProvider language) async {
    await showModalBottomSheet<void>(
      context: context,
      builder: (sheet) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
              child: Text(context.tr('Choose language', 'Chọn ngôn ngữ'),
                  style: Theme.of(sheet).textTheme.titleLarge),
            ),
            for (final option in LanguageProvider.options)
              ListTile(
                title: Text(option.nativeName),
                subtitle: Text(option.name),
                trailing: language.code == option.code
                    ? Icon(Icons.check, color: sheet.palette.brand)
                    : null,
                onTap: () async {
                  await language.setLanguage(option.code);
                  if (sheet.mounted) Navigator.pop(sheet);
                },
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _showPrivacy() async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.tr('Privacy overview', 'Thông tin quyền riêng tư')),
        content: Text(context.tr(
          'Your profile, meal logs, nutrition analyses, and weight history are stored with your account to sync the app. Food photos are sent to the AI provider configured by YakurtLife for analysis and are not saved as photo files by YakurtLife. If you rate an analysis, that feedback is stored to help improve estimates. You can permanently delete account-linked server data here.',
          'Hồ sơ, bữa ăn, kết quả phân tích dinh dưỡng và lịch sử cân nặng được lưu cùng tài khoản để đồng bộ ứng dụng. Ảnh món ăn được gửi đến nhà cung cấp AI mà YakurtLife đang cấu hình để phân tích; YakurtLife không lưu ảnh thành tệp trên máy chủ. Nếu bạn đánh giá kết quả, phản hồi sẽ được lưu để cải thiện ước tính. Bạn có thể xóa vĩnh viễn dữ liệu gắn với tài khoản tại đây.')),
        actions: [TextButton(onPressed: () => Navigator.pop(dialogContext), child: Text(context.tr('Close', 'Đóng')))],
      ),
    );
  }

  Future<void> _confirmDeleteAccount() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.tr('Delete your account?', 'Xóa tài khoản của bạn?')),
        content: Text(context.tr(
          'This permanently deletes your account, profile, meal history, nutrition analyses, and weight records. This cannot be undone.',
          'Thao tác này xóa vĩnh viễn tài khoản, hồ sơ, lịch sử bữa ăn, kết quả phân tích và dữ liệu cân nặng. Bạn không thể hoàn tác.')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: Text(context.tr('Cancel', 'Hủy'))),
          TextButton(onPressed: () => Navigator.pop(dialogContext, true), child: Text(context.tr('Delete permanently', 'Xóa vĩnh viễn'), style: TextStyle(color: context.palette.error))),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    try {
      await AuthService().deleteAccount();
      await context.read<AppProvider>().clearForSignOut();
      await context.read<LifestyleProvider>().clearForSignOut();
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute<void>(builder: (_) => const WelcomeScreen()),
        (_) => false,
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(context.tr('Could not delete account: $error', 'Không thể xóa tài khoản: $error')),
      ));
    }
  }

  Widget _card(dynamic palette, Widget child) => Container(
        decoration: BoxDecoration(
          color: palette.surface,
          border: Border.all(color: palette.outline),
          borderRadius: BorderRadius.circular(18),
        ),
        child: child,
      );
}
