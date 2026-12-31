import 'package:material_ui/material_ui.dart';

import '../core/app_spacing.dart';
import '../models/application_record.dart';
import '../theme/app_colors.dart';
import 'app_card.dart';
import 'status_badge.dart';

class ApplicationStatusOverview extends StatelessWidget {
  const ApplicationStatusOverview({
    super.key,
    required this.applications,
    this.onViewAll,
  });

  final List<ApplicationRecord> applications;
  final VoidCallback? onViewAll;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final counts = <ApplicationStatus, int>{
      for (final status in ApplicationStatus.values) status: 0,
    };
    for (final record in applications) {
      counts[record.status] = (counts[record.status] ?? 0) + 1;
    }
    final total = applications.length;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Application status', style: theme.textTheme.titleMedium),
              ),
              if (onViewAll != null)
                TextButton(onPressed: onViewAll, child: const Text('View all')),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
            child: SizedBox(
              height: 10,
              child: Row(
                children: [
                  for (final entry in counts.entries)
                    if (entry.value > 0)
                      Expanded(
                        flex: entry.value,
                        child: Container(
                          color: AppColors.statusColor(
                            _statusTone(entry.key),
                            theme.brightness,
                          ),
                        ),
                      ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              for (final status in ApplicationStatus.values)
                StatusBadge(
                  label: '${_shortLabel(status)} · ${counts[status] ?? 0}',
                  tone: _statusTone(status),
                  compact: true,
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          const Divider(height: 1),
          for (final record in applications.take(3)) ...[
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        record.company,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        record.updatedLabel,
                        style: theme.textTheme.bodySmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                StatusBadge(
                  label: record.statusLabel,
                  tone: record.tone,
                  compact: true,
                ),
              ],
            ),
          ],
          if (total == 0) ...[
            const SizedBox(height: AppSpacing.md),
            Text('No applications yet.', style: theme.textTheme.bodySmall),
          ],
        ],
      ),
    );
  }

  static StatusTone _statusTone(ApplicationStatus status) {
    switch (status) {
      case ApplicationStatus.saved:
        return StatusTone.neutral;
      case ApplicationStatus.applied:
        return StatusTone.info;
      case ApplicationStatus.shortlisted:
      case ApplicationStatus.offered:
        return StatusTone.success;
      case ApplicationStatus.interview:
        return StatusTone.warning;
      case ApplicationStatus.rejected:
        return StatusTone.danger;
    }
  }

  static String _shortLabel(ApplicationStatus status) {
    switch (status) {
      case ApplicationStatus.saved:
        return 'Saved';
      case ApplicationStatus.applied:
        return 'Applied';
      case ApplicationStatus.shortlisted:
        return 'Shortlisted';
      case ApplicationStatus.interview:
        return 'Interview';
      case ApplicationStatus.offered:
        return 'Offered';
      case ApplicationStatus.rejected:
        return 'Rejected';
    }
  }
}
