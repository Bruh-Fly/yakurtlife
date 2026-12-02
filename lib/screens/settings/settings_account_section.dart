import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';

import '../../l10n/l10n.dart';
import '../../providers/app_provider.dart';
import '../../providers/lifestyle_provider.dart';
import '../../services/api_client.dart';
import '../../services/auth_service.dart';
import '../../services/sync_queue_service.dart';
import '../../widgets/guest_sign_in_dialog.dart';
import '../subscription_screen.dart';
import '../welcome_screen.dart';
import 'settings_widgets.dart';

class SettingsAccountSection extends StatefulWidget {
  const SettingsAccountSection({super.key});

  @override
  State<SettingsAccountSection> createState() => _SettingsAccountSectionState();
}

class _SettingsAccountSectionState extends State<SettingsAccountSection> {
  Future<GoogleSignInAccount?>? _currentUserFuture;

  @override
  void initState() {
    super.initState();
    if (!context.read<AppProvider>().isGuestMode) {
      _currentUserFuture = context.read<AuthService>().currentUser;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isGuest = context.watch<AppProvider>().isGuestMode;
    if (isGuest) {
      return Column(
        children: [
          GuestAccountNoticeCard(
            onUpgraded: () {
              setState(() {
                _currentUserFuture = context.read<AuthService>().currentUser;
              });
            },
          ),
          const SizedBox(height: 12),
          SettingsActionCard(
            title: l10n.guestClearDataTitle,
            subtitle: l10n.guestClearDataSubtitle,
            icon: Icons.delete_outline_rounded,
            onTap: () => _confirmClearGuestData(context),
            destructive: true,
          ),
        ],
      );
    }
    _currentUserFuture ??= context.read<AuthService>().currentUser;
    return Column(
      children: [
        FutureBuilder<GoogleSignInAccount?>(
          future: _currentUserFuture,
          builder: (context, snapshot) {
            final account = snapshot.data;
            return Column(
              children: [
                SettingsValueCard(
                  title: l10n.userId,
                  value: account?.id ?? l10n.loadingEllipsis,
                  icon: Icons.badge_outlined,
                  selectable: true,
                ),
                const SizedBox(height: 10),
                SettingsValueCard(
                  title: l10n.emailAddress,
                  value: account?.email ?? l10n.notSignedIn,
                  icon: Icons.email_outlined,
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 10),
        SettingsActionCard(
          title: l10n.subscription,
          subtitle: l10n.manageProPlan,
          icon: Icons.workspace_premium_rounded,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(builder: (_) => const SubscriptionScreen()),
          ),
        ),
        const SizedBox(height: 10),
        SettingsActionCard(
          title: l10n.reset,
          subtitle: l10n.resetSubtitle,
          icon: Icons.restart_alt_rounded,
          onTap: () => _confirmReset(context),
          destructive: true,
        ),
        const SizedBox(height: 10),
        SettingsActionCard(
          title: l10n.logOut,
          subtitle: l10n.logOutSubtitle,
          icon: Icons.logout_rounded,
          onTap: () => _signOut(context),
        ),
        const SizedBox(height: 10),
        SettingsActionCard(
          title: l10n.deleteAccount,
          subtitle: l10n.deleteAccountSubtitle,
          icon: Icons.delete_forever_rounded,
          onTap: () => _confirmDelete(context),
          destructive: true,
        ),
      ],
    );
  }

  Future<void> _confirmReset(BuildContext context) async {
    final l10n = context.l10n;
    final confirmed = await showSettingsConfirmDialog(
      context,
      l10n.resetAccountTitle,
      l10n.resetAccountMessage,
      danger: true,
    );
    if (!confirmed || !context.mounted) {
      return;
    }
    final api = context.read<ApiClient>();
    final auth = context.read<AuthService>();
    final app = context.read<AppProvider>();
    final life = context.read<LifestyleProvider>();
    final syncQueue = context.read<SyncQueueService?>();
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    try {
      await api.resetAccountData();
      await syncQueue?.clearActiveAccountJobs();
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
          SnackBar(content: Text(L10nHelpers.apiError(l10n, error))),
        );
      }
    }
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final l10n = context.l10n;
    final confirmed = await showSettingsConfirmDialog(
      context,
      l10n.deleteAccountTitle,
      l10n.deleteAccountMessage,
      danger: true,
    );
    if (!confirmed || !context.mounted) {
      return;
    }
    final auth = context.read<AuthService>();
    final app = context.read<AppProvider>();
    final life = context.read<LifestyleProvider>();
    final syncQueue = context.read<SyncQueueService?>();
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    try {
      await auth.deleteAccount();
      await syncQueue?.clearActiveAccountJobs();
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
          SnackBar(content: Text(L10nHelpers.apiError(l10n, error))),
        );
      }
    }
  }

  Future<void> _signOut(BuildContext context) async {
    final auth = context.read<AuthService>();
    final app = context.read<AppProvider>();
    final life = context.read<LifestyleProvider>();
    final syncQueue = context.read<SyncQueueService?>();
    final navigator = Navigator.of(context);
    await syncQueue?.onSignOut();
    await app.clearForSignOut(preservePendingInStorage: true);
    await life.clearForSignOut(preservePendingInStorage: true);
    await auth.signOut();
    if (mounted) {
      navigator.pushAndRemoveUntil(
        MaterialPageRoute<void>(builder: (_) => const WelcomeScreen()),
        (_) => false,
      );
    }
  }

  Future<void> _confirmClearGuestData(BuildContext context) async {
    final l10n = context.l10n;
    final confirmed = await showSettingsConfirmDialog(
      context,
      l10n.guestClearDataTitle,
      l10n.guestClearDataMessage,
      danger: true,
    );
    if (!confirmed || !context.mounted) {
      return;
    }
    final auth = context.read<AuthService>();
    final app = context.read<AppProvider>();
    final life = context.read<LifestyleProvider>();
    final navigator = Navigator.of(context);
    await app.clearForSignOut();
    await life.clearForSignOut();
    await auth.exitGuestMode(clearProfile: true);
    app.setGuestMode(false);
    if (mounted) {
      navigator.pushAndRemoveUntil(
        MaterialPageRoute<void>(builder: (_) => const WelcomeScreen()),
        (_) => false,
      );
    }
  }
}
