import 'package:material_ui/material_ui.dart';

import '../core/app_icons.dart';
import '../core/app_spacing.dart';
import '../core/demo_data.dart';
import '../models/placement_drive.dart';
import '../models/placement_update.dart';
import '../theme/app_colors.dart';
import 'app_card.dart';
import 'status_badge.dart';

class PlacementUpdatesFeed extends StatelessWidget {
  const PlacementUpdatesFeed({
    super.key,
    required this.updates,
    this.onSelectDrive,
  });

  final List<PlacementUpdate> updates;
  final ValueChanged<PlacementDrive>? onSelectDrive;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final drives = {for (final drive in DemoData.drives) drive.id: drive};

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < updates.length; i++) ...[
            if (i > 0) const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.md,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        _iconFor(updates[i].category),
                        size: 16,
                        color: AppColors.statusColor(
                          updates[i].tone,
                          theme.brightness,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Flexible(
                        child: StatusBadge(
                          label: updates[i].categoryLabel,
                          tone: updates[i].tone,
                          compact: true,
                        ),
                      ),
                      const Spacer(),
                      Flexible(
                        child: Text(
                          updates[i].postedLabel,
                          style: theme.textTheme.labelSmall,
                          textAlign: TextAlign.right,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(updates[i].title, style: theme.textTheme.titleSmall),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(updates[i].body, style: theme.textTheme.bodySmall),
                  if (updates[i].driveId != null &&
                      drives.containsKey(updates[i].driveId) &&
                      onSelectDrive != null)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: () => onSelectDrive!(drives[updates[i].driveId]!),
                        icon: const Icon(AppIcons.arrowForward, size: 16),
                        label: const Text('Check drive'),
                        style: TextButton.styleFrom(
                          foregroundColor: scheme.primary,
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.xs,
                          ),
                          minimumSize: const Size(0, 32),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  static IconData _iconFor(UpdateCategory category) {
    switch (category) {
      case UpdateCategory.announcement:
        return AppIcons.campus;
      case UpdateCategory.deadline:
        return AppIcons.schedule;
      case UpdateCategory.result:
        return AppIcons.checkFilled;
      case UpdateCategory.preparation:
        return AppIcons.lightbulb;
    }
  }
}
