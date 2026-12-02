import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../services/guest_upgrade_helper.dart';
import '../theme/app_theme.dart';

/// Shows an invitation dialog when a Guest taps an account-required feature
/// (AI photo scan, Rewards, Pro, AI recipes from photo) without ever calling
/// a protected backend endpoint.
Future<bool> showGuestSignInDialog(
  BuildContext context, {
  required String featureName,
}) async {
  final l10n = context.l10n;
  final p = context.palette;
  final shouldSignIn = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      backgroundColor: p.surface,
      icon: Icon(Icons.lock_person_outlined, color: p.brand, size: 32),
      title: Text(
        l10n.guestFeatureRequiresAccountTitle(featureName),
        style: TextStyle(color: p.textPrimary),
      ),
      content: Text(
        l10n.guestFeatureRequiresAccountBody,
        style: TextStyle(color: p.textSecondary, height: 1.4),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: Text(l10n.cancel, style: TextStyle(color: p.textSecondary)),
        ),
        FilledButton.icon(
          onPressed: () => Navigator.pop(dialogContext, true),
          icon: const Icon(Icons.g_mobiledata_rounded, size: 22),
          label: Text(l10n.guestSignInAction),
        ),
      ],
    ),
  );
  if (shouldSignIn != true || !context.mounted) {
    return false;
  }
  return GuestUpgradeHelper.upgradeGuestWithGoogleSignIn(context);
}

/// Compact, non-intrusive backup reminder banner shown on TodayScreen in Guest mode.
class GuestBackupBanner extends StatefulWidget {
  const GuestBackupBanner({super.key, this.onDismiss});

  final VoidCallback? onDismiss;

  @override
  State<GuestBackupBanner> createState() => _GuestBackupBannerState();
}

class _GuestBackupBannerState extends State<GuestBackupBanner> {
  bool _busy = false;

  Future<void> _signIn() async {
    if (_busy) {
      return;
    }
    setState(() => _busy = true);
    try {
      await GuestUpgradeHelper.upgradeGuestWithGoogleSignIn(context);
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 10, 8, 10),
        decoration: BoxDecoration(
          color: p.brandSoft,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: p.brand.withValues(alpha: 0.35)),
        ),
        child: Row(
          children: [
            Icon(Icons.phone_android_rounded, color: p.brand, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.guestBannerCompact,
                    style: TextStyle(
                      color: p.textPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TextButton(
                      onPressed: _busy ? null : _signIn,
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: const Size(48, 36),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: _busy
                          ? SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: p.brand,
                              ),
                            )
                          : Text(
                              l10n.guestSignInToBackup,
                              style: TextStyle(
                                color: p.brand,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
            if (widget.onDismiss != null)
              IconButton(
                tooltip: l10n.cancel,
                onPressed: widget.onDismiss,
                style: IconButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  foregroundColor: p.textSecondary,
                ),
                icon: const Icon(Icons.close_rounded, size: 18),
              ),
          ],
        ),
      ),
    );
  }
}

/// Prominent Guest card used in ProfileScreen, RewardsScreen, and SubscriptionScreen
/// clearly explaining that data is stored only on this device and offering Google Sign-In.
class GuestAccountNoticeCard extends StatefulWidget {
  const GuestAccountNoticeCard({super.key, this.featureTitle, this.onUpgraded});

  final String? featureTitle;
  final VoidCallback? onUpgraded;

  @override
  State<GuestAccountNoticeCard> createState() => _GuestAccountNoticeCardState();
}

class _GuestAccountNoticeCardState extends State<GuestAccountNoticeCard> {
  bool _busy = false;

  Future<void> _signIn() async {
    if (_busy) {
      return;
    }
    setState(() => _busy = true);
    try {
      final ok = await GuestUpgradeHelper.upgradeGuestWithGoogleSignIn(context);
      if (ok && mounted) {
        widget.onUpgraded?.call();
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: p.brand.withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: p.brandSoft,
                child: Icon(Icons.person_outline_rounded, color: p.brand),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.featureTitle ?? l10n.guestModeBadge,
                      style: TextStyle(
                        color: p.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.guestLocalOnlyTitle,
                      style: TextStyle(
                        color: p.brand,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            l10n.guestLocalOnlyNotice,
            style: TextStyle(
              color: p.textSecondary,
              fontSize: 12,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _busy ? null : _signIn,
              icon: _busy
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.g_mobiledata_rounded, size: 24),
              label: Text(l10n.guestSignInToBackup),
            ),
          ),
        ],
      ),
    );
  }
}
