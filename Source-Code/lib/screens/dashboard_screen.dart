import 'package:material_ui/material_ui.dart';

import '../core/app_icons.dart';
import '../core/app_spacing.dart';
import '../core/demo_data.dart';
import '../models/application_record.dart';
import '../models/placement_drive.dart';
import '../theme/app_colors.dart';
import '../widgets/app_card.dart';
import '../widgets/application_status_overview.dart';
import '../widgets/campus_hero_card.dart';
import '../widgets/deadline_timeline.dart';
import '../widgets/interview_schedule_card.dart';
import '../widgets/opportunity_card.dart';
import '../widgets/placement_detail_sheet.dart';
import '../widgets/placement_updates_feed.dart';
import '../widgets/responsive_columns.dart';
import '../widgets/responsive_grid.dart';
import '../widgets/section_header.dart';
import '../widgets/stat_tile.dart';
import '../widgets/status_badge.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.onNavigate,
    required this.onOpenDrive,
    this.onShowDriveDetails,
    this.savedDriveIds,
    this.onToggleSave,
  });

  final ValueChanged<int> onNavigate;
  final ValueChanged<PlacementDrive> onOpenDrive;
  final ValueChanged<PlacementDrive>? onShowDriveDetails;
  final Set<String>? savedDriveIds;
  final ValueChanged<PlacementDrive>? onToggleSave;

  void _showDriveDetails(BuildContext context, PlacementDrive drive) {
    if (onShowDriveDetails != null) {
      onShowDriveDetails!(drive);
      return;
    }
    final saved = savedDriveIds?.contains(drive.id) ?? false;
    PlacementDetailSheet.show(
      context: context,
      drive: drive,
      profile: DemoData.profile,
      isSaved: saved,
      onToggleSave: onToggleSave == null ? null : () => onToggleSave!(drive),
      onCheckEligibility: () => onOpenDrive(drive),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final profile = DemoData.profile;
    final drives = DemoData.upcomingDrives;
    final eligibleDrives =
        drives.where((drive) => drive.eligibilityReasons(profile).isEmpty).toList();
    final interviews = DemoData.interviews;
    final applications = DemoData.applications;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CampusHeroCard(
          name: profile.name.split(' ').first,
          programme:
              '${profile.programme} · ${profile.degreeLevel.name.toUpperCase()}',
          completeness: profile.completeness,
          onAction: () => onNavigate(2),
        ),
        const SizedBox(height: AppSpacing.xxl),
        SectionHeader(
          title: 'At a glance',
          subtitle: 'Your placement activity in one view',
        ),
        ResponsiveGrid(
          itemExtent: 176,
          maxColumns: 4,
          children: [
            StatTile(
              value: '${applications.length}',
              label: 'Applications',
              icon: AppIcons.applications,
              tone: StatusTone.info,
              onTap: () => onNavigate(3),
            ),
            StatTile(
              value: '${interviews.length}',
              label: 'Interviews scheduled',
              icon: AppIcons.calendar,
              tone: StatusTone.warning,
              onTap: () => onNavigate(3),
            ),
            StatTile(
              value: '${applications.where((a) => a.status == ApplicationStatus.shortlisted).length}',
              label: 'Shortlisted',
              icon: AppIcons.checkFilled,
              tone: StatusTone.success,
              onTap: () => onNavigate(3),
            ),
            StatTile(
              value: '${eligibleDrives.length}',
              label: 'Eligible drives',
              icon: AppIcons.drives,
              tone: StatusTone.info,
              onTap: () => onNavigate(2),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xxl),
        ResponsiveColumns(
          primary: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(
                title: 'Upcoming placement drives',
                subtitle: 'Sorted by application deadline · all degree streams',
                actionLabel: 'View all',
                onAction: () => onNavigate(2),
              ),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = AppSpacing.gridColumns(constraints.maxWidth, max: 2);
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: AppSpacing.md,
                      mainAxisSpacing: AppSpacing.md,
                      mainAxisExtent: 420,
                    ),
                    itemCount: drives.take(4).length,
                    itemBuilder: (context, index) {
                      final drive = drives[index];
                      final saved = savedDriveIds?.contains(drive.id) ?? false;
                      return OpportunityCard(
                        drive: drive,
                        eligible: drive.eligibilityReasons(profile).isEmpty,
                        bookmarked: saved,
                        onBookmark: onToggleSave == null
                            ? null
                            : () => onToggleSave!(drive),
                        onTap: () => _showDriveDetails(context, drive),
                      );
                    },
                  );
                },
              ),
              const SizedBox(height: AppSpacing.xxl),
              SectionHeader(
                title: 'Interview schedules',
                subtitle: 'Confirmed rounds and preparation links',
              ),
              ResponsiveGrid(
                itemExtent: 376,
                maxColumns: 2,
                children: [
                  for (final interview in interviews)
                    InterviewScheduleCard(
                      interview: interview,
                      onPrepare: () => onNavigate(4),
                    ),
                ],
              ),
            ],
          ),
          sidebar: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(
                title: 'Deadlines & schedule',
                subtitle: 'Closest dates first',
              ),
              DeadlineTimeline(
                deadlines: DemoData.deadlines,
                onSelectDrive: (drive) => _showDriveDetails(context, drive),
              ),
              const SizedBox(height: AppSpacing.xxl),
              SectionHeader(
                title: 'Placement updates',
                subtitle: 'Latest notices from the placement cell',
              ),
              PlacementUpdatesFeed(
                updates: DemoData.updates,
                onSelectDrive: (drive) => _showDriveDetails(context, drive),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xxl),
        SectionHeader(
          title: 'Application status',
          subtitle: 'Where you stand across every drive',
          actionLabel: 'Open tracker',
          onAction: () => onNavigate(3),
        ),
        ApplicationStatusOverview(
          applications: applications,
          onViewAll: () => onNavigate(3),
        ),
        const SizedBox(height: AppSpacing.xxl),
        SectionHeader(
          title: 'Your next steps',
          subtitle: 'Stay prepared and keep your profile current',
        ),
        ResponsiveGrid(
          itemExtent: 152,
          maxColumns: 2,
          children: [
            AppCard(
              onTap: () => onNavigate(4),
              child: Row(
                children: [
                  _QuickIcon(
                    icon: AppIcons.prep,
                    color: scheme.tertiaryContainer,
                    tint: scheme.onTertiaryContainer,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Interview preparation',
                            style: theme.textTheme.titleMedium),
                        const SizedBox(height: AppSpacing.xxs),
                        Text(
                          '${DemoData.prepTasks.where((t) => t.completed).length} of ${DemoData.prepTasks.length} tasks completed',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  const Icon(AppIcons.arrowForward, size: 18),
                ],
              ),
            ),
            AppCard(
              onTap: () => onNavigate(5),
              child: Row(
                children: [
                  _QuickIcon(
                    icon: AppIcons.profile,
                    color: scheme.secondaryContainer,
                    tint: scheme.onSecondaryContainer,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Student profile',
                            style: theme.textTheme.titleMedium),
                        const SizedBox(height: AppSpacing.xxs),
                        Text(
                          '${profile.completeness}% complete · ${profile.skills.length} skills listed',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  const Icon(AppIcons.arrowForward, size: 18),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xxl),
        SectionHeader(
          title: 'All-degree coverage',
          subtitle: 'Engineering · Arts · Science · Commerce · Management · UG & PG',
        ),
        Wrap(
          spacing: AppSpacing.xs,
          runSpacing: AppSpacing.xs,
          children: [
            for (final stream in DemoData.streams)
              StatusBadge(label: stream, tone: StatusTone.neutral, compact: true),
          ],
        ),
      ],
    );
  }
}

class _QuickIcon extends StatelessWidget {
  const _QuickIcon({
    required this.icon,
    required this.color,
    required this.tint,
  });

  final IconData icon;
  final Color color;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      ),
      child: Icon(icon, color: tint),
    );
  }
}
