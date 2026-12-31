import 'package:flutter/material.dart';

import '../core/app_icons.dart';
import '../core/app_spacing.dart';
import '../models/interview_schedule.dart';
import '../theme/app_colors.dart';
import 'app_card.dart';
import 'status_badge.dart';

class InterviewScheduleCard extends StatelessWidget {
  const InterviewScheduleCard({
    super.key,
    required this.interview,
    this.onPrepare,
  });

  final InterviewSchedule interview;
  final VoidCallback? onPrepare;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tone = interview.tone;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 56,
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                decoration: BoxDecoration(
                  color: AppColors.statusContainer(tone, theme.brightness),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                ),
                child: Column(
                  children: [
                    Text(
                      interview.dateLabel.split(', ').last.split(' ').first,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: AppColors.statusColor(tone, theme.brightness),
                      ),
                    ),
                    Text(
                      interview.dateLabel.split(' ')[1],
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: AppColors.statusColor(tone, theme.brightness),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(interview.company, style: theme.textTheme.labelLarge),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(interview.role, style: theme.textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.xs),
                    StatusBadge(
                      label: interview.round,
                      tone: tone,
                      compact: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          const Divider(height: 1),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.lg,
            runSpacing: AppSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _Meta(
                icon: AppIcons.schedule,
                label: '${interview.dateLabel} · ${interview.timeLabel}',
              ),
              _Meta(
                icon: AppIcons.calendar,
                label: '${interview.modeLabel} · ${interview.durationMinutes} min',
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          _Meta(icon: AppIcons.location, label: interview.location),
          if (onPrepare != null) ...[
            const SizedBox(height: AppSpacing.md),
            Align(
              alignment: Alignment.centerRight,
              child: FilledTonalButton.icon(
                onPressed: onPrepare,
                icon: const Icon(AppIcons.prep, size: 18),
                label: const Text('Prepare for interview'),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: scheme.onSurfaceVariant),
        const SizedBox(width: AppSpacing.xs),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
