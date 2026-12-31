import 'package:material_ui/material_ui.dart';

import '../core/app_icons.dart';
import '../core/app_spacing.dart';
import '../core/demo_data.dart';
import '../models/placement_drive.dart';
import '../theme/app_colors.dart';
import '../widgets/app_card.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/opportunity_card.dart';
import '../widgets/placement_detail_sheet.dart';
import '../widgets/responsive_grid.dart';
import '../widgets/section_header.dart';
import '../widgets/status_badge.dart';

/// Bookmarked opportunities with deadline tracking and eligibility summaries.
class SavedOpportunitiesScreen extends StatefulWidget {
  const SavedOpportunitiesScreen({
    super.key,
    required this.savedDriveIds,
    required this.onToggleSave,
    required this.onOpenDrive,
    this.onBrowseDrives,
  });

  final Set<String> savedDriveIds;
  final ValueChanged<PlacementDrive> onToggleSave;
  final ValueChanged<PlacementDrive> onOpenDrive;
  final VoidCallback? onBrowseDrives;

  @override
  State<SavedOpportunitiesScreen> createState() =>
      _SavedOpportunitiesScreenState();
}

class _SavedOpportunitiesScreenState extends State<SavedOpportunitiesScreen> {
  String _sort = 'Deadline';
  bool _eligibleOnly = false;

  static const _sortOptions = ['Deadline', 'Company'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final profile = DemoData.profile;
    final saved = DemoData.drives
        .where((drive) => widget.savedDriveIds.contains(drive.id))
        .toList();
    final eligibleCount = saved
        .where((drive) => drive.eligibilityReasons(profile).isEmpty)
        .length;
    final visible = saved.where((drive) {
      return !_eligibleOnly || drive.eligibilityReasons(profile).isEmpty;
    }).toList();
    if (_sort == 'Deadline') {
      visible.sort((a, b) => a.deadlineDate.compareTo(b.deadlineDate));
    } else {
      visible.sort((a, b) => a.company.compareTo(b.company));
    }
    final nextDeadline = saved.isEmpty
        ? null
        : saved.reduce(
            (earliest, drive) =>
                drive.deadlineDate.isBefore(earliest.deadlineDate)
                    ? drive
                    : earliest,
          );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Saved opportunities',
          subtitle: 'Bookmarked drives to review before the deadline',
          actionLabel: widget.onBrowseDrives == null ? null : 'Explore drives',
          onAction: widget.onBrowseDrives,
        ),
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.lg),
          backgroundColor: scheme.secondaryContainer,
          borderColor: Colors.transparent,
          child: Row(
            children: [
              Icon(AppIcons.bookmarked,
                  color: scheme.onSecondaryContainer),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${saved.length} saved · $eligibleCount eligible',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: scheme.onSecondaryContainer,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      nextDeadline == null
                          ? 'Bookmark drives from Placements to build your shortlist.'
                          : 'Next deadline: ${nextDeadline.company} · ${nextDeadline.deadlineLabel}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSecondaryContainer,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (saved.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              SegmentedButton<String>(
                segments: [
                  for (final option in _sortOptions)
                    ButtonSegment<String>(
                      value: option,
                      label: Text(option),
                    ),
                ],
                selected: {_sort},
                onSelectionChanged: (selection) =>
                    setState(() => _sort = selection.first),
              ),
              const SizedBox(width: AppSpacing.sm),
              FilterChip(
                label: const Text('Eligible only'),
                selected: _eligibleOnly,
                showCheckmark: false,
                onSelected: (value) => setState(() => _eligibleOnly = value),
              ),
            ],
          ),
        ],
        const SizedBox(height: AppSpacing.xl),
        if (visible.isEmpty)
          EmptyStateView(
            icon: AppIcons.bookmark,
            title: saved.isEmpty
                ? 'No saved opportunities yet'
                : 'No eligible saved drives',
            message: saved.isEmpty
                ? 'Tap the bookmark on any placement card to keep it handy here.'
                : 'Turn off the eligible-only filter to see all saved drives.',
            actionLabel: saved.isEmpty ? 'Browse drives' : 'Show all saved',
            onAction: saved.isEmpty
                ? widget.onBrowseDrives
                : () => setState(() => _eligibleOnly = false),
          )
        else
          ResponsiveGrid(
            itemExtent: 420,
            maxColumns: 2,
            children: [
              for (final drive in visible)
                OpportunityCard(
                  drive: drive,
                  eligible: drive.eligibilityReasons(profile).isEmpty,
                  bookmarked: true,
                  onBookmark: () => widget.onToggleSave(drive),
                  onTap: () => PlacementDetailSheet.show(
                    context: context,
                    drive: drive,
                    profile: profile,
                    isSaved: true,
                    onToggleSave: () => widget.onToggleSave(drive),
                    onCheckEligibility: () => widget.onOpenDrive(drive),
                  ),
                ),
            ],
          ),
        const SizedBox(height: AppSpacing.xl),
        if (nextDeadline != null)
          AppCard(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  AppIcons.warning,
                  color:
                      AppColors.statusColor(StatusTone.warning, theme.brightness),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Deadline reminder',
                        style: theme.textTheme.titleSmall,
                      ),
                      const SizedBox(height: AppSpacing.xxs),
                      Text(
                        '${nextDeadline.company} closes in ${nextDeadline.daysUntilDeadline()} day(s). Check your eligibility and submit on time.',
                        style: theme.textTheme.bodySmall,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      StatusBadge(
                        label: nextDeadline.deadlineLabel,
                        tone: nextDeadline.daysUntilDeadline() <= 3
                            ? StatusTone.warning
                            : StatusTone.info,
                        compact: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
