import 'package:material_ui/material_ui.dart';

import '../core/app_icons.dart';
import '../core/app_spacing.dart';
import '../core/demo_data.dart';
import '../models/recruitment_round.dart';
import '../theme/app_colors.dart';
import '../widgets/app_card.dart';
import '../widgets/section_header.dart';
import '../widgets/status_badge.dart';

/// Stage-by-stage recruitment rounds across campus drives.
class RecruitmentRoundsScreen extends StatelessWidget {
  const RecruitmentRoundsScreen({
    super.key,
    this.onOpenInterviews,
    this.onOpenPrep,
  });

  final VoidCallback? onOpenInterviews;
  final VoidCallback? onOpenPrep;

  @override
  Widget build(BuildContext context) {
    final pipelines = DemoData.recruitmentPipelines;
    final totalRounds = pipelines.fold<int>(
      0,
      (sum, pipeline) => sum + pipeline.rounds.length,
    );
    final completedRounds = pipelines.fold<int>(
      0,
      (sum, pipeline) => sum + pipeline.completedCount,
    );
    final activeRounds = pipelines
        .where((pipeline) => pipeline.activeRound != null)
        .length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Recruitment rounds',
          subtitle: 'See every selection stage and what comes next',
        ),
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.lg),
          backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
          borderColor: Colors.transparent,
          child: Row(
            children: [
              Icon(
                AppIcons.trend,
                color: Theme.of(context).colorScheme.onSecondaryContainer,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$completedRounds of $totalRounds rounds completed',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color:
                                Theme.of(context).colorScheme.onSecondaryContainer,
                          ),
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      '$activeRounds drives have an active round right now',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color:
                                Theme.of(context).colorScheme.onSecondaryContainer,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Wrap(
          spacing: AppSpacing.xs,
          runSpacing: AppSpacing.xs,
          children: [
            for (final stage in RecruitmentStage.values)
              StatusBadge(
                label: _stageTitle(stage),
                tone: StatusTone.neutral,
                compact: true,
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.xl),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 900 ? 2 : 1;
            final cardColumns = <Widget>[];
            for (var column = 0; column < columns; column++) {
              if (column > 0) {
                cardColumns.add(const SizedBox(width: AppSpacing.lg));
              }
              cardColumns.add(
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (var i = column; i < pipelines.length; i += columns)
                        ...[
                          _PipelineCard(
                            pipeline: pipelines[i],
                            onOpenInterviews: onOpenInterviews,
                            onOpenPrep: onOpenPrep,
                          ),
                          const SizedBox(height: AppSpacing.lg),
                        ],
                    ],
                  ),
                ),
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: cardColumns,
            );
          },
        ),
        const SizedBox(height: AppSpacing.xl),
        if (onOpenPrep != null || onOpenInterviews != null)
          AppCard(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Row(
              children: [
                const Icon(AppIcons.lightbulb),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(
                    'Prepare for the round you are in with focused guides and checklists.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                if (onOpenPrep != null)
                  FilledButton.tonalIcon(
                    onPressed: onOpenPrep,
                    icon: const Icon(AppIcons.prep, size: 18),
                    label: const Text('Prep resources'),
                  ),
              ],
            ),
          ),
      ],
    );
  }

  static String _stageTitle(RecruitmentStage stage) => switch (stage) {
        RecruitmentStage.screening => '1 · Screening',
        RecruitmentStage.aptitude => '2 · Aptitude',
        RecruitmentStage.technical => '3 · Technical / Case',
        RecruitmentStage.hr => '4 · HR',
        RecruitmentStage.offer => '5 · Offer',
      };
}

class _PipelineCard extends StatelessWidget {
  const _PipelineCard({
    required this.pipeline,
    required this.onOpenInterviews,
    required this.onOpenPrep,
  });

  final RecruitmentPipeline pipeline;
  final VoidCallback? onOpenInterviews;
  final VoidCallback? onOpenPrep;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                ),
                alignment: Alignment.center,
                child: Text(
                  pipeline.company.substring(0, 1).toUpperCase(),
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: scheme.onPrimaryContainer,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      pipeline.company,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      pipeline.role,
                      style: theme.textTheme.titleMedium,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                  child: LinearProgressIndicator(
                    value: pipeline.progress,
                    minHeight: 8,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                '${pipeline.completedCount}/${pipeline.rounds.length} cleared',
                style: theme.textTheme.labelMedium,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          const Divider(height: 1),
          for (final round in pipeline.rounds) _RoundTile(round: round),
          if (onOpenInterviews != null || onOpenPrep != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                if (onOpenInterviews != null)
                  Flexible(
                    child: TextButton.icon(
                      onPressed: onOpenInterviews,
                      icon: const Icon(AppIcons.calendar, size: 16),
                      label: const Text('Schedule'),
                    ),
                  ),
                if (onOpenPrep != null)
                  Flexible(
                    child: TextButton.icon(
                      onPressed: onOpenPrep,
                      icon: const Icon(AppIcons.prep, size: 16),
                      label: const Text('Prepare'),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _RoundTile extends StatelessWidget {
  const _RoundTile({required this.round});

  final RecruitmentRound round;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = AppColors.statusColor(round.tone, theme.brightness);
    final container = AppColors.statusContainer(round.tone, theme.brightness);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: container,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Icon(
              round.status == RoundStatus.completed
                  ? AppIcons.checkFilled
                  : round.status == RoundStatus.active
                      ? AppIcons.schedule
                      : AppIcons.chevronRight,
              size: 17,
              color: color,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        round.title,
                        style: theme.textTheme.titleSmall,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    StatusBadge(
                      label: round.statusLabel,
                      tone: round.tone,
                      compact: true,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  '${round.stageLabel} · ${round.scheduleLabel}',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: round.status == RoundStatus.active ? color : null,
                    fontWeight: round.status == RoundStatus.active
                        ? FontWeight.w700
                        : null,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  round.summary,
                  style: theme.textTheme.bodySmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  'Tip: ${round.tip}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
