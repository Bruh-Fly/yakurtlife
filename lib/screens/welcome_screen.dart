import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../providers/app_provider.dart';
import '../providers/lifestyle_provider.dart';
import '../services/auth_service.dart';
import '../services/guest_upgrade_helper.dart';
import '../services/sync_queue_service.dart';
import '../theme/app_theme.dart';
import 'main_screen.dart';
import 'onboarding/onboarding_flow.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: p.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(25, 22, 25, 20),
                child: Column(
                  children: [
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 29,
                            height: 29,
                            decoration: BoxDecoration(
                              color: p.brand,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              Icons.eco_outlined,
                              color: p.onBrand,
                              size: 17,
                            ),
                          ),
                          const SizedBox(width: 9),
                          Flexible(
                            child: Text(
                              l10n.appName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: p.textPrimary,
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.6,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: constraints.maxHeight * .075),
                    Container(
                      width: 96,
                      height: 96,
                      decoration: BoxDecoration(
                        color: p.brand,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: p.brand.withValues(alpha: .15),
                            blurRadius: 28,
                            offset: const Offset(0, 9),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.local_fire_department_outlined,
                        color: p.onBrand,
                        size: 43,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      l10n.welcomeHeadline,
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .textTheme
                          .headlineLarge
                          ?.copyWith(fontSize: 31, height: 1.12),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      l10n.welcomeSubtitle,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: p.textSecondary,
                        fontSize: 14,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 30),
                    _Benefit(
                      icon: Icons.camera_alt_outlined,
                      text: l10n.welcomeBenefitPhoto,
                    ),
                    _Benefit(
                      icon: Icons.donut_large_outlined,
                      text: l10n.welcomeBenefitMacros,
                    ),
                    _Benefit(
                      icon: Icons.tune_rounded,
                      text: l10n.welcomeBenefitGoals,
                    ),
                    const SizedBox(height: 26),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _loading ? null : _startOnboarding,
                        child: Text(l10n.getStarted),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: _loading ? null : _signInExisting,
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(48, 52),
                          foregroundColor: p.textPrimary,
                          side: BorderSide(color: p.outline),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(AppRadius.md),
                          ),
                        ),
                        child: _loading
                            ? SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: p.brand,
                                ),
                              )
                            : Text(
                                l10n.welcomeHaveAccount,
                                textAlign: TextAlign.center,
                              ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    SizedBox(
                      width: double.infinity,
                      child: TextButton(
                        onPressed: _loading ? null : _tryWithoutSignIn,
                        child: Text(
                          l10n.tryWithoutSignIn,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _startOnboarding() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const OnboardingFlow()),
    );
  }

  Future<void> _tryWithoutSignIn() async {
    final authService = context.read<AuthService>();
    final app = context.read<AppProvider>();
    final life = context.read<LifestyleProvider>();
    final syncQueue = context.read<SyncQueueService?>();
    final l10n = context.l10n;
    final navigator = Navigator.of(context);
    setState(() => _loading = true);
    try {
      final guestProfile = AuthService.buildDefaultGuestProfile(
        defaultName: l10n.guestDefaultName,
      );
      await GuestUpgradeHelper.enterGuestSession(
        profile: guestProfile,
        auth: authService,
        app: app,
        life: life,
        syncQueue: syncQueue,
      );
      if (!mounted) {
        return;
      }
      navigator.pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const MainScreen()),
      );
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  Future<void> _signInExisting() async {
    final authService = context.read<AuthService>();
    final life = context.read<LifestyleProvider>();
    final app = context.read<AppProvider>();
    final syncQueue = context.read<SyncQueueService?>();
    final l10n = context.l10n;
    setState(() => _loading = true);
    final profile = await authService.signInExisting();
    if (!mounted) {
      return;
    }
    setState(() => _loading = false);

    if (profile != null) {
      await app.setAccountUid(profile.uid);
      await life.setAccountUid(profile.uid);
      await syncQueue?.setActiveAccount(profile.uid);
      await life.configureMeasurements(
        weight: profile.weight,
        targetWeight: profile.targetWeight,
        height: profile.height,
        age: profile.age,
        sex: profile.sex,
        activity: profile.activity,
        goal: profile.goal,
        rate: profile.rate,
      );
      await life.setStepGoal(profile.stepsGoal);
      await app.updateCalorieGoal(
        profile.dailyCalories,
        syncToBackend: false,
      );
      await app.updateMacroGoals(
        protein: profile.proteinGoal,
        carbs: profile.carbsGoal,
        fat: profile.fatGoal,
        syncToBackend: false,
      );
      await app.loadAccountDataFromBackend();
      await life.refreshWeightsFromBackend();
      if (!mounted) {
        return;
      }
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const MainScreen()),
      );
      return;
    }

    final error = authService.lastSignInError;
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.signInFailed),
          duration: const Duration(seconds: 6),
        ),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.noSavedProfileFound),
        duration: const Duration(seconds: 7),
      ),
    );
  }
}

class _Benefit extends StatelessWidget {
  const _Benefit({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: p.surface,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(icon, color: p.brand, size: 19),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: p.textPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
