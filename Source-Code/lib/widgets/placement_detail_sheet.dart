import 'package:material_ui/material_ui.dart';

import '../core/app_icons.dart';
import '../core/app_spacing.dart';
import '../models/placement_drive.dart';
import '../models/student_profile.dart';
import '../theme/app_colors.dart';
import 'status_badge.dart';

/// Full drive details shown when a placement card is tapped.
class PlacementDetailSheet {
  static Future<void> show({
    required BuildContext context,
    required PlacementDrive drive,
    required StudentProfile profile,
    required VoidCallback onCheckEligibility,
    bool isSaved = false,
    VoidCallback? onToggleSave,
  }) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final reasons = drive.eligibilityReasons(profile);
    final eligible = reasons.isEmpty;

    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: scheme.surfaceContainerLow,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXl),
        ),
      ),
      builder: (sheetContext) => SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.sm,
          AppSpacing.xl,
          AppSpacing.xxl,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: scheme.outline.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    drive.company.substring(0, 1).toUpperCase(),
                    style: theme.textTheme.headlineMedium?.copyWith(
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
                      Text(drive.company, style: theme.textTheme.labelLarge),
                      const SizedBox(height: AppSpacing.xxs),
                      Text(drive.role, style: theme.textTheme.headlineSmall),
                    ],
                  ),
                ),
                if (onToggleSave != null)
                  IconButton(
                    onPressed: onToggleSave,
                    tooltip: isSaved ? 'Remove bookmark' : 'Save drive',
                    visualDensity: VisualDensity.compact,
                    icon: Icon(
                      isSaved ? AppIcons.bookmarked : AppIcons.bookmark,
                      color: isSaved ? scheme.primary : scheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: [
                StatusBadge(label: drive.typeLabel, tone: StatusTone.info, compact: true),
                StatusBadge(
                  label: eligible ? 'Eligible' : 'Check criteria',
                  tone: eligible ? StatusTone.success : StatusTone.warning,
                  icon: eligible ? AppIcons.check : AppIcons.warning,
                  compact: true,
                ),
                StatusBadge(
                  label: drive.deadlineLabel,
                  tone: drive.daysUntilDeadline() <= 3
                      ? StatusTone.warning
                      : StatusTone.neutral,
                  icon: AppIcons.schedule,
                  compact: true,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            _DetailGrid(drive: drive),
            const SizedBox(height: AppSpacing.xl),
            _Section(title: 'About this drive', body: drive.description),
            const SizedBox(height: AppSpacing.lg),
            _Section(
              title: 'Eligibility criteria',
              body: drive.eligibilitySummary,
              extra: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppSpacing.sm),
                  _CriteriaLine(
                    icon: AppIcons.degree,
                    label:
                        'Degree level: ${drive.degreeLevels.map((l) => l == DegreeLevel.ug ? 'UG' : 'PG').join(' / ')}',
                  ),
                  _CriteriaLine(
                    icon: AppIcons.campus,
                    label: 'Eligible programmes: ${drive.programmes.isEmpty ? 'All programmes' : drive.programmes.join(', ')}',
                  ),
                  _CriteriaLine(
                    icon: AppIcons.shield,
                    label: 'Maximum active backlogs: ${drive.maxBacklogs}',
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: [
                      for (final skill in drive.requiredSkills)
                        StatusBadge(
                          label: skill,
                          tone: StatusTone.info,
                          compact: true,
                        ),
                    ],
                  ),
                  if (reasons.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.md),
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      decoration: BoxDecoration(
                        color: AppColors.statusContainer(
                          StatusTone.warning,
                          theme.brightness,
                        ),
                        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Your profile gaps',
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: AppColors.statusColor(
                                StatusTone.warning,
                                theme.brightness,
                              ),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          for (final reason in reasons)
                            Padding(
                              padding: const EdgeInsets.only(bottom: AppSpacing.xxs),
                              child: Text(
                                '• $reason',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: AppColors.statusColor(
                                    StatusTone.warning,
                                    theme.brightness,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(sheetContext).pop(),
                    child: const Text('Close'),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  flex: 2,
                  child: FilledButton.icon(
                    onPressed: () {
                      Navigator.of(sheetContext).pop();
                      onCheckEligibility();
                    },
                    icon: const Icon(AppIcons.eligibility, size: 18),
                    label: const Text('Full eligibility check'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailGrid extends StatelessWidget {
  const _DetailGrid({required this.drive});

  final PlacementDrive drive;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final items = <(IconData, String, String)>[
      (AppIcons.package, 'Salary / Stipend', drive.compensation),
      (AppIcons.location, 'Location', drive.location),
      (AppIcons.schedule, 'Application deadline',
          '${drive.deadlineLabel} · ${drive.deadlineDisplay}'),
      (AppIcons.calendar, 'Drive date', drive.driveDateLabel),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 520 ? 2 : 1;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: AppSpacing.md,
            mainAxisSpacing: AppSpacing.md,
            mainAxisExtent: 88,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) {
            final (icon, label, value) = items[index];
            return Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
              child: Row(
                children: [
                  Icon(icon, size: 20, color: theme.colorScheme.primary),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(label, style: theme.textTheme.bodySmall),
                        Text(
                          value,
                          style: theme.textTheme.titleSmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.body,
    this.extra,
  });

  final String title;
  final String body;
  final Widget? extra;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: theme.textTheme.titleMedium),
        const SizedBox(height: AppSpacing.xs),
        Text(body, style: theme.textTheme.bodyMedium),
        ?extra,
      ],
    );
  }
}

class _CriteriaLine extends StatelessWidget {
  const _CriteriaLine({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 16,
            color: theme.colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(child: Text(label, style: theme.textTheme.bodySmall)),
        ],
      ),
    );
  }
}
