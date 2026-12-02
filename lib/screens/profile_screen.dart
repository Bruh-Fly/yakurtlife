import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../providers/app_provider.dart';
import '../providers/lifestyle_provider.dart';
import '../services/api_client.dart';
import '../services/auth_service.dart';
import '../services/sync_queue_service.dart';
import '../theme/app_theme.dart';
import '../widgets/guest_sign_in_dialog.dart';
import 'admin_center_screen.dart';
import 'settings_screen.dart';
import 'welcome_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    final life = context.watch<LifestyleProvider>();
    return SafeArea(
      child: Consumer<AppProvider>(
        builder: (context, provider, _) => ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(22, 20, 22, 120),
          children: [
            Text(
              l10n.accountAndGoals,
              style: TextStyle(color: p.textSecondary, fontSize: 12),
            ),
            const SizedBox(height: 3),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.navProfile,
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(fontSize: 28),
                  ),
                ),
                IconButton(
                  tooltip: l10n.settings,
                  icon: const Icon(Icons.settings_rounded),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => const SettingsScreen(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 21),
            if (provider.isGuestMode)
              const GuestAccountNoticeCard()
            else
              const _AccountCard(),
            const SizedBox(height: 16),
            const _BuddyCard(),
            const SizedBox(height: 22),
            _SectionHeading(
              title: l10n.weightProgress,
              action: l10n.update,
              onTap: () => _addWeight(context, life),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: p.surface,
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.monitor_weight_outlined, color: p.brand),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          life.weightHistory.isEmpty
                              ? l10n.addFirstWeight
                              : '${L10nHelpers.formatDecimal(context, life.weightHistory.first)} kg',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      if (life.weightHistory.length > 1)
                        Text(
                          '${life.weightHistory.length} ${l10n.entries}',
                          style:
                              TextStyle(color: p.textSecondary, fontSize: 11),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    life.weightHistory.length > 1
                        ? '${l10n.previous}: ${L10nHelpers.formatDecimal(context, life.weightHistory[1])} kg'
                        : l10n.weightSavedDevice,
                    style: TextStyle(color: p.textSecondary, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            _SectionHeading(
              title: l10n.dailyGoal,
              action: l10n.edit,
              onTap: () => _editCalories(context, provider),
            ),
            const SizedBox(height: 10),
            _GoalCard(calories: provider.calorieGoal),
            const SizedBox(height: 22),
            _SectionHeading(
              title: l10n.nutritionGoals,
              action: l10n.edit,
              onTap: () => _editMacros(context, provider),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _MacroGoal(
                    label: l10n.protein,
                    amount: provider.proteinGoal.round(),
                    unit: 'g',
                    color: p.protein,
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: _MacroGoal(
                    label: l10n.carbs,
                    amount: provider.carbsGoal.round(),
                    unit: 'g',
                    color: p.carbs,
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: _MacroGoal(
                    label: l10n.fat,
                    amount: provider.fatGoal.round(),
                    unit: 'g',
                    color: p.fat,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
            _SectionHeading(title: l10n.overview, action: null),
            const SizedBox(height: 10),
            _OverviewCard(
              mealCount: provider.allMeals.length,
              consumed: provider.todayCalories,
            ),
            const SizedBox(height: 24),
            if (!provider.isGuestMode) ...[
              const _AdminCenterEntry(),
              const SizedBox(height: 8),
            ],
            _SettingsRow(
              icon: Icons.info_outline,
              title: l10n.aboutYakurtLife,
              subtitle: l10n.yourNutritionCompanion,
            ),
            if (!provider.isGuestMode) ...[
              const SizedBox(height: 8),
              _SettingsRow(
                icon: Icons.logout_rounded,
                title: l10n.signOut,
                subtitle: l10n.signOutOnDevice,
                destructive: true,
                onTap: () => _signOut(context),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _addWeight(BuildContext context, LifestyleProvider life) async {
    final l10n = context.l10n;
    final controller = TextEditingController(
      text:
          life.weightHistory.isEmpty ? '' : life.weightHistory.first.toString(),
    );
    try {
      final value = await showDialog<double>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(l10n.updateWeight),
          content: TextField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: l10n.weight,
              suffixText: 'kg',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(l10n.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(
                dialogContext,
                double.tryParse(controller.text.replaceAll(',', '.')),
              ),
              child: Text(l10n.save),
            ),
          ],
        ),
      );
      if (value != null && value > 0 && value < 500) {
        await life.addWeight(value);
      }
    } finally {
      controller.dispose();
    }
  }

  Future<void> _editCalories(BuildContext context, AppProvider provider) async {
    final l10n = context.l10n;
    final controller = TextEditingController(text: '${provider.calorieGoal}');
    final p = context.palette;
    final value = await showModalBottomSheet<int>(
      context: context,
      isScrollControlled: true,
      backgroundColor: p.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) => _EditSheet(
        title: l10n.calorieGoal,
        onSave: () {
          final parsed = int.tryParse(controller.text);
          if (parsed != null && parsed >= 500 && parsed <= 10000) {
            Navigator.pop(sheetContext, parsed);
          }
        },
        child: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(
            labelText: l10n.dailyCalories,
            suffixText: l10n.kcal,
          ),
        ),
      ),
    );
    controller.dispose();
    if (value != null) {
      await provider.updateCalorieGoal(value);
    }
  }

  Future<void> _editMacros(BuildContext context, AppProvider provider) async {
    final l10n = context.l10n;
    final protein =
        TextEditingController(text: '${provider.proteinGoal.round()}');
    final carbs = TextEditingController(text: '${provider.carbsGoal.round()}');
    final fat = TextEditingController(text: '${provider.fatGoal.round()}');
    final p = context.palette;
    final values = await showModalBottomSheet<List<double>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: p.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) => _EditSheet(
        title: l10n.nutritionGoals,
        onSave: () {
          final pValue = double.tryParse(protein.text);
          final cValue = double.tryParse(carbs.text);
          final fValue = double.tryParse(fat.text);
          if (pValue != null &&
              cValue != null &&
              fValue != null &&
              pValue >= 0 &&
              cValue >= 0 &&
              fValue >= 0) {
            Navigator.pop(sheetContext, [pValue, cValue, fValue]);
          }
        },
        child: Column(
          children: [
            TextField(
              controller: protein,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(
                labelText: l10n.protein,
                suffixText: 'g',
                prefixIcon: Icon(Icons.circle, color: p.protein, size: 12),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: carbs,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(
                labelText: l10n.carbs,
                suffixText: 'g',
                prefixIcon: Icon(Icons.circle, color: p.carbs, size: 12),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: fat,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(
                labelText: l10n.fat,
                suffixText: 'g',
                prefixIcon: Icon(Icons.circle, color: p.fat, size: 12),
              ),
            ),
          ],
        ),
      ),
    );
    protein.dispose();
    carbs.dispose();
    fat.dispose();
    if (values != null) {
      await provider.updateMacroGoals(
        protein: values[0],
        carbs: values[1],
        fat: values[2],
      );
    }
  }

  Future<void> _signOut(BuildContext context) async {
    final p = context.palette;
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: p.surface,
        title: Text(
          l10n.signOutQuestion,
          style: TextStyle(color: p.textPrimary),
        ),
        content: Text(
          l10n.signOutReenterHint,
          style: TextStyle(color: p.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.stay, style: TextStyle(color: p.textSecondary)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.signOut, style: TextStyle(color: p.error)),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) {
      return;
    }
    final app = context.read<AppProvider>();
    final life = context.read<LifestyleProvider>();
    final authService = context.read<AuthService>();
    final syncQueue = context.read<SyncQueueService?>();
    await syncQueue?.onSignOut();
    await app.clearForSignOut(preservePendingInStorage: true);
    await life.clearForSignOut(preservePendingInStorage: true);
    await authService.signOut();
    if (!context.mounted) {
      return;
    }
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const WelcomeScreen()),
      (_) => false,
    );
  }
}

class _AdminCenterEntry extends StatefulWidget {
  const _AdminCenterEntry();

  @override
  State<_AdminCenterEntry> createState() => _AdminCenterEntryState();
}

class _AdminCenterEntryState extends State<_AdminCenterEntry> {
  late final Future<Map<String, dynamic>> _capabilities;

  @override
  void initState() {
    super.initState();
    _capabilities = context.read<AppProvider>().isGuestMode
        ? Future.value(const <String, dynamic>{})
        : context.read<ApiClient>().getAdminCapabilities();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FutureBuilder<Map<String, dynamic>>(
      future: _capabilities,
      builder: (context, snapshot) {
        if (snapshot.data?['capabilities']?['view_admin'] != true) {
          return const SizedBox.shrink();
        }
        return _SettingsRow(
          icon: Icons.admin_panel_settings_outlined,
          title: l10n.adminCenter,
          subtitle: l10n.adminCenterSubtitle,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(builder: (_) => const AdminCenterScreen()),
          ),
        );
      },
    );
  }
}

class _BuddyCard extends StatelessWidget {
  const _BuddyCard();

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: p.brandSoft,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(Icons.group_add_outlined, color: p.brand, size: 25),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.buddyTitle,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                Text(l10n.buddySubtitle, style: const TextStyle(fontSize: 11)),
              ],
            ),
          ),
          TextButton(
            onPressed: () async {
              await Clipboard.setData(
                ClipboardData(text: l10n.inviteShareMessage),
              );
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.inviteCopied)),
                );
              }
            },
            child: Text(l10n.invite),
          ),
        ],
      ),
    );
  }
}

class _AccountCard extends StatefulWidget {
  const _AccountCard();

  @override
  State<_AccountCard> createState() => _AccountCardState();
}

class _AccountCardState extends State<_AccountCard> {
  late final Future<({String name, String email, ImageProvider? image})>
      _accountFuture;

  @override
  void initState() {
    super.initState();
    final authService = context.read<AuthService>();
    _accountFuture = _loadAccount(authService);
  }

  Future<({String name, String email, ImageProvider? image})> _loadAccount(
    AuthService authService,
  ) async {
    final user = await authService.currentUser;
    final profile = await authService.loadCachedProfileForSession();
    final name = profile?.name.trim().isNotEmpty == true
        ? profile!.name
        : (user?.displayName?.trim().isNotEmpty == true
            ? user!.displayName!
            : '');
    final email = user?.email ?? '';
    final photo = profile?.photoUrl ?? user?.photoUrl;
    return (name: name, email: email, image: _decodeAvatar(photo));
  }

  ImageProvider? _decodeAvatar(String? photo) {
    if (photo == null || photo.isEmpty) {
      return null;
    }
    if (photo.startsWith('data:image/') && photo.contains(',')) {
      try {
        return MemoryImage(
          base64Decode(photo.substring(photo.indexOf(',') + 1)),
        );
      } catch (_) {
        return null;
      }
    }
    return NetworkImage(photo);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: FutureBuilder<({String name, String email, ImageProvider? image})>(
        future: _accountFuture,
        builder: (context, snapshot) {
          final data = snapshot.data;
          final name = data != null && data.name.isNotEmpty
              ? data.name
              : l10n.yakurtLifeAccount;
          final email = data != null && data.email.isNotEmpty
              ? data.email
              : l10n.googleConnected;
          final image = data?.image;
          return Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: p.brandSoft,
                backgroundImage: image,
                child: image == null
                    ? Icon(Icons.person_outline, color: p.brand)
                    : null,
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: p.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: p.textSecondary, fontSize: 11),
                    ),
                  ],
                ),
              ),
              Icon(Icons.verified_rounded, color: p.success, size: 18),
            ],
          );
        },
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.title,
    required this.action,
    this.onTap,
  });

  final String title;
  final String? action;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontSize: 15),
            ),
          ),
          if (action != null)
            TextButton(
              onPressed: onTap,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 9),
                minimumSize: const Size(48, 48),
              ),
              child: Text(
                action!,
                style: TextStyle(
                  color: context.palette.brand,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      );
}

class _GoalCard extends StatelessWidget {
  const _GoalCard({required this.calories});

  final int calories;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(19),
      decoration: BoxDecoration(
        color: p.brand,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.energy,
                  style: TextStyle(
                    color: p.onBrand.withValues(alpha: .72),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  L10nHelpers.formatInt(context, calories),
                  style: TextStyle(
                    color: p.onBrand,
                    fontSize: 34,
                    fontWeight: FontWeight.w700,
                    height: 1,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 3),
            child: Text(
              l10n.kcalPerDay,
              style: TextStyle(
                color: p.onBrand.withValues(alpha: .78),
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MacroGoal extends StatelessWidget {
  const _MacroGoal({
    required this.label,
    required this.amount,
    required this.unit,
    required this.color,
  });

  final String label;
  final int amount;
  final String unit;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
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
          const SizedBox(height: 13),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              '$amount$unit',
              style: TextStyle(
                color: p.textPrimary,
                fontSize: 19,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: p.textSecondary, fontSize: 10),
          ),
        ],
      ),
    );
  }
}

class _OverviewCard extends StatelessWidget {
  const _OverviewCard({required this.mealCount, required this.consumed});

  final int mealCount;
  final int consumed;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Row(
        children: [
          Expanded(
            child: _OverviewStat(
              value: L10nHelpers.formatInt(context, mealCount),
              label: l10n.foodsLogged,
              color: p.brand,
            ),
          ),
          Container(width: 1, height: 34, color: p.outline),
          Expanded(
            child: _OverviewStat(
              value: L10nHelpers.formatInt(context, consumed),
              label: l10n.kcalToday,
              color: p.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _OverviewStat extends StatelessWidget {
  const _OverviewStat({
    required this.value,
    required this.label,
    required this.color,
  });

  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            style:
                TextStyle(color: context.palette.textSecondary, fontSize: 10),
          ),
        ],
      );
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.destructive = false,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool destructive;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final color = destructive ? p.error : p.textSecondary;
    return Material(
      color: p.surface,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.md),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Icon(icon, color: color, size: 19),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: destructive ? p.error : p.textPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(color: p.textSecondary, fontSize: 10),
                    ),
                  ],
                ),
              ),
              if (onTap != null)
                Icon(
                  Icons.chevron_right_rounded,
                  color: p.textSecondary,
                  size: 20,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EditSheet extends StatelessWidget {
  const _EditSheet({
    required this.title,
    required this.child,
    required this.onSave,
  });

  final String title;
  final Widget child;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        22,
        13,
        22,
        MediaQuery.viewInsetsOf(context).bottom + 22,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 34,
              height: 4,
              decoration: BoxDecoration(
                color: p.outline,
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 18),
          child,
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onSave,
              child: Text(context.l10n.saveChanges),
            ),
          ),
        ],
      ),
    );
  }
}
