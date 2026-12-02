import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';

import '../../providers/app_provider.dart';
import '../../providers/language_provider.dart';
import '../../providers/lifestyle_provider.dart';
import '../../services/api_client.dart';
import '../../services/api_exception.dart';
import '../../services/auth_service.dart';
import '../subscription_screen.dart';
import '../welcome_screen.dart';
import 'settings_widgets.dart';

class SettingsAccountSection extends StatefulWidget {
  const SettingsAccountSection({super.key});

  @override
  State<SettingsAccountSection> createState() => _SettingsAccountSectionState();
}

class _SettingsAccountSectionState extends State<SettingsAccountSection> {
  late final Future<GoogleSignInAccount?> _currentUserFuture;

  @override
  void initState() {
    super.initState();
    _currentUserFuture = context.read<AuthService>().currentUser;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FutureBuilder<GoogleSignInAccount?>(
          future: _currentUserFuture,
          builder: (context, snapshot) {
            final account = snapshot.data;
            return Column(
              children: [
                SettingsValueCard(
                  title: 'User ID',
                  value: account?.id ?? 'Loading…',
                  icon: Icons.badge_outlined,
                  selectable: true,
                ),
                const SizedBox(height: 10),
                SettingsValueCard(
                  title: 'Email address',
                  value: account?.email ?? 'Not signed in',
                  icon: Icons.email_outlined,
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 10),
        SettingsActionCard(
          title: 'Subscription',
          subtitle: 'Manage your YakurtLife Pro plan',
          icon: Icons.workspace_premium_rounded,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(builder: (_) => const SubscriptionScreen()),
          ),
        ),
        const SizedBox(height: 10),
        SettingsActionCard(
          title: 'Reset',
          subtitle: 'Remove tracked data and start again',
          icon: Icons.restart_alt_rounded,
          onTap: () => _confirmReset(context),
          destructive: true,
        ),
        const SizedBox(height: 10),
        SettingsActionCard(
          title: 'Log out',
          subtitle: 'Sign out of this account on this device',
          icon: Icons.logout_rounded,
          onTap: () => _signOut(context),
        ),
        const SizedBox(height: 10),
        SettingsActionCard(
          title: 'Delete account',
          subtitle: 'Permanently remove your account and data',
          icon: Icons.delete_forever_rounded,
          onTap: () => _confirmDelete(context),
          destructive: true,
        ),
      ],
    );
  }

  Future<void> _confirmReset(BuildContext context) async {
    final confirmed = await showSettingsConfirmDialog(
      context,
      'Reset account data?',
      'This removes your profile, meal diary, weight history, rewards, and scan usage. Your account and subscription stay active.',
      danger: true,
    );
    if (!confirmed || !context.mounted) {
      return;
    }
    final api = context.read<ApiClient>();
    final auth = context.read<AuthService>();
    final app = context.read<AppProvider>();
    final life = context.read<LifestyleProvider>();
    final lang = context.read<LanguageProvider>().code;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    try {
      await api.resetAccountData();
      await auth.clearCachedProfile();
      await app.clearForSignOut();
      await life.clearForSignOut();
      if (!mounted) {
        return;
      }
      navigator.pushAndRemoveUntil(
        MaterialPageRoute<void>(builder: (_) => const WelcomeScreen()),
        (_) => false,
      );
    } catch (error) {
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(
            content:
                Text(ApiException.userMessageFor(error, languageCode: lang)),
          ),
        );
      }
    }
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showSettingsConfirmDialog(
      context,
      'Delete your account?',
      'This permanently removes the account and all its data.',
      danger: true,
    );
    if (!confirmed || !context.mounted) {
      return;
    }
    final auth = context.read<AuthService>();
    final app = context.read<AppProvider>();
    final life = context.read<LifestyleProvider>();
    final lang = context.read<LanguageProvider>().code;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    try {
      await auth.deleteAccount();
      await app.clearForSignOut();
      await life.clearForSignOut();
      if (!mounted) {
        return;
      }
      navigator.pushAndRemoveUntil(
        MaterialPageRoute<void>(builder: (_) => const WelcomeScreen()),
        (_) => false,
      );
    } catch (error) {
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(
            content:
                Text(ApiException.userMessageFor(error, languageCode: lang)),
          ),
        );
      }
    }
  }

  Future<void> _signOut(BuildContext context) async {
    final auth = context.read<AuthService>();
    final app = context.read<AppProvider>();
    final life = context.read<LifestyleProvider>();
    final navigator = Navigator.of(context);
    await app.clearForSignOut();
    await life.clearForSignOut();
    await auth.signOut();
    if (mounted) {
      navigator.pushAndRemoveUntil(
        MaterialPageRoute<void>(builder: (_) => const WelcomeScreen()),
        (_) => false,
      );
    }
  }
}
