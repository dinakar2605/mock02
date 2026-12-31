import 'package:material_ui/material_ui.dart';

import '../core/app_icons.dart';
import '../core/app_spacing.dart';
import '../models/placement_drive.dart';
import '../theme/app_colors.dart';
import 'app_card.dart';
import 'status_badge.dart';

/// Placement opportunity card summarising the company, role, compensation,
/// location, eligibility, application deadline and drive details.
/// Tapping the card opens [PlacementDetailSheet] for the complete drive brief.
class OpportunityCard extends StatelessWidget {
  const OpportunityCard({
    super.key,
    required this.drive,
    required this.eligible,
    this.onTap,
    this.onBookmark,
    this.bookmarked = false,
    this.compact = false,
  });

  final PlacementDrive drive;
  final bool eligible;
  final VoidCallback? onTap;
  final VoidCallback? onBookmark;
  final bool bookmarked;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final urgent = drive.daysUntilDeadline() <= 3;

    return AppCard(
      onTap: onTap,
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
                  drive.company.substring(0, 1).toUpperCase(),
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
                      drive.company,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      drive.role,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              if (onBookmark != null)
                IconButton(
                  onPressed: onBookmark,
                  tooltip: bookmarked ? 'Remove bookmark' : 'Save drive',
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints.tightFor(width: 36, height: 36),
                  icon: Icon(
                    bookmarked ? AppIcons.bookmarked : AppIcons.bookmark,
                    color: bookmarked ? scheme.primary : scheme.onSurfaceVariant,
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xxs,
            children: [
              StatusBadge(
                label: drive.typeLabel,
                tone: StatusTone.info,
                compact: true,
              ),
              StatusBadge(
                label: eligible ? 'Eligible for you' : 'Check criteria',
                tone: eligible ? StatusTone.success : StatusTone.warning,
                icon: eligible ? AppIcons.check : AppIcons.warning,
                compact: true,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: _MetaColumn(
                  icon: AppIcons.package,
                  label: 'Salary / Stipend',
                  value: drive.compensation,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _MetaColumn(
                  icon: AppIcons.location,
                  label: 'Location',
                  value: drive.location,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      AppIcons.degree,
                      size: 15,
                      color: scheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Expanded(
                      child: RichText(
                        maxLines: compact ? 1 : 2,
                        overflow: TextOverflow.ellipsis,
                        text: TextSpan(
                          style: theme.textTheme.bodySmall,
                          children: [
                            WidgetSpan(
                              alignment: PlaceholderAlignment.middle,
                              child: Text(
                                'Eligibility: ',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            TextSpan(text: drive.eligibilityDetail),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Row(
                  children: [
                    Icon(
                      AppIcons.schedule,
                      size: 15,
                      color: urgent ? scheme.tertiary : scheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Expanded(
                      child: RichText(
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        text: TextSpan(
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: urgent ? scheme.tertiary : null,
                            fontWeight: urgent ? FontWeight.w700 : null,
                          ),
                          children: [
                            WidgetSpan(
                              alignment: PlaceholderAlignment.middle,
                              child: Text(
                                'Apply by ',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            TextSpan(
                              text: '${drive.deadlineDisplay} · ${drive.deadlineLabel}',
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (!compact) ...[
            const Spacer(),
            const Divider(height: 1),
            const SizedBox(height: AppSpacing.sm),
            Text(
              drive.description,
              style: theme.textTheme.bodySmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ] else
            const Spacer(),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Drive: ${drive.driveDateLabel}',
                  style: theme.textTheme.labelSmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                'View drive details',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: scheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: AppSpacing.xxs),
              Icon(
                AppIcons.chevronRight,
                size: 16,
                color: scheme.primary,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetaColumn extends StatelessWidget {
  const _MetaColumn({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: scheme.primary),
        const SizedBox(width: AppSpacing.xs),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: theme.textTheme.labelSmall),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                value,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
