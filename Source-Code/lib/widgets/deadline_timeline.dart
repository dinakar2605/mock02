import 'package:material_ui/material_ui.dart';

import '../core/app_icons.dart';
import '../core/app_spacing.dart';
import '../core/demo_data.dart';
import '../models/placement_drive.dart';
import '../theme/app_colors.dart';
import 'app_card.dart';
import 'status_badge.dart';

class DeadlineTimeline extends StatelessWidget {
  const DeadlineTimeline({
    super.key,
    required this.deadlines,
    this.onSelectDrive,
    this.maxItems = 4,
  });

  final List<DashboardDeadline> deadlines;
  final ValueChanged<PlacementDrive>? onSelectDrive;
  final int maxItems;

  @override
  Widget build(BuildContext context) {
    final visible = deadlines.take(maxItems).toList();

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < visible.length; i++) ...[
            if (i > 0) const Divider(height: 1),
            _DeadlineRow(
              item: visible[i],
              onTap: visible[i].drive != null && onSelectDrive != null
                  ? () => onSelectDrive!(visible[i].drive!)
                  : null,
            ),
          ],
        ],
      ),
    );
  }
}

class _DeadlineRow extends StatelessWidget {
  const _DeadlineRow({
    required this.item,
    required this.onTap,
  });

  final DashboardDeadline item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isInterview = item.kind == DashboardDeadlineKind.interview;
    final tone = isInterview ? StatusTone.warning : StatusTone.info;
    final icon = isInterview ? AppIcons.calendar : AppIcons.schedule;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.md,
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.statusContainer(tone, theme.brightness),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${item.date.day}',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: AppColors.statusColor(tone, theme.brightness),
                        fontSize: 18,
                      ),
                    ),
                    Text(
                      _month(item.date.month),
                      style: theme.textTheme.labelSmall?.copyWith(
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
                    Text(
                      item.title,
                      style: theme.textTheme.titleSmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Row(
                      children: [
                        Icon(icon, size: 13, color: theme.colorScheme.onSurfaceVariant),
                        const SizedBox(width: AppSpacing.xxs),
                        Flexible(
                          child: Text(
                            item.subtitle,
                            style: theme.textTheme.bodySmall,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              StatusBadge(
                label: item.countdownLabel,
                tone: tone,
                compact: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  static String _month(int month) {
    const months = [
      'JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN',
      'JUL', 'AUG', 'SEP', 'OCT', 'NOV', 'DEC',
    ];
    return months[month - 1];
  }
}
