import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/l10n.dart';
import '../../services/app_database.dart';
import '../../services/sync_queue_service.dart';
import '../../theme/app_theme.dart';

class TodaySyncBanner extends StatelessWidget {
  const TodaySyncBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final queue = context.watch<SyncQueueService?>();
    if (queue == null || (!queue.hasUnsyncedWork && !queue.isSyncing)) {
      return const SizedBox.shrink();
    }
    final p = context.palette;
    final l10n = context.l10n;

    final bool hasFailed = queue.failedCount > 0;
    final bool pausedAuth = queue.isPausedForAuth && queue.pendingCount > 0;
    final IconData icon;
    final Color accent;
    final String message;

    if (hasFailed) {
      icon = Icons.error_outline_rounded;
      accent = p.error;
      message = l10n.syncBannerFailed(queue.failedCount);
    } else if (pausedAuth) {
      icon = Icons.lock_clock_outlined;
      accent = p.carbs;
      message = l10n.syncBannerPausedAuth;
    } else if (queue.isSyncing) {
      icon = Icons.sync_rounded;
      accent = p.brand;
      message = l10n.syncBannerSyncing;
    } else {
      icon = Icons.cloud_off_outlined;
      accent = p.brand;
      message = l10n.syncBannerPending(queue.pendingCount);
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: Semantics(
        liveRegion: true,
        label: message,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: accent.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: accent.withValues(alpha: 0.35)),
          ),
          child: Row(
            children: [
              if (queue.isSyncing && !hasFailed)
                SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: accent,
                  ),
                )
              else
                Icon(icon, color: accent, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  message,
                  style: TextStyle(
                    color: p.textPrimary,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (hasFailed)
                TextButton(
                  onPressed: () => _showFailedJobsSheet(context, queue),
                  child: Text(
                    l10n.syncReviewAction,
                    style: TextStyle(color: accent),
                  ),
                )
              else if (!queue.isSyncing &&
                  !pausedAuth &&
                  queue.pendingCount > 0)
                TextButton(
                  onPressed: () => queue.flush(forceDue: true),
                  child: Text(
                    l10n.syncNowAction,
                    style: TextStyle(color: accent),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showFailedJobsSheet(
    BuildContext context,
    SyncQueueService queue,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.palette.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => ChangeNotifierProvider<SyncQueueService>.value(
        value: queue,
        child: const _FailedSyncJobsSheet(),
      ),
    );
  }
}

class _FailedSyncJobsSheet extends StatelessWidget {
  const _FailedSyncJobsSheet();

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final l10n = context.l10n;
    final queue = context.watch<SyncQueueService>();
    final jobs = queue.failedJobs;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.syncFailedSheetTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 6),
            Text(
              l10n.syncFailedItemHint,
              style: TextStyle(color: p.textSecondary, fontSize: 12),
            ),
            const SizedBox(height: 14),
            if (jobs.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(l10n.done),
                  ),
                ),
              )
            else
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: jobs.length,
                  separatorBuilder: (_, __) => Divider(color: p.outline),
                  itemBuilder: (context, index) {
                    final job = jobs[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        children: [
                          Icon(Icons.error_outline, color: p.error, size: 20),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _jobTitle(l10n, job),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  job.operation,
                                  style: TextStyle(
                                    color: p.textSecondary,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: () => queue.retryJob(job.id),
                            child: Text(l10n.retry),
                          ),
                          TextButton(
                            onPressed: () => queue.discardJob(job.id),
                            child: Text(
                              l10n.syncDiscardAction,
                              style: TextStyle(color: p.error),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _jobTitle(AppLocalizations l10n, SyncQueueRecord job) {
    try {
      final json = jsonDecode(job.payloadJson) as Map<String, dynamic>;
      final name = json['name'] as String?;
      if (name != null && name.trim().isNotEmpty) {
        return name;
      }
      final weight = json['weight_kg'];
      if (weight != null) {
        return '${l10n.weight}: $weight kg';
      }
    } catch (_) {}
    return switch (job.entityType) {
      'meal' => l10n.meals,
      'weight' => l10n.weight,
      'nutrition_goals' => l10n.goal,
      'profile' => l10n.navProfile,
      _ => job.entityType,
    };
  }
}
