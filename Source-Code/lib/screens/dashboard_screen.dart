import 'package:flutter/material.dart';

import '../core/app_icons.dart';
import '../core/app_spacing.dart';
import '../core/demo_data.dart';
import '../models/application_record.dart';
import '../models/placement_drive.dart';
import '../theme/app_colors.dart';
import '../widgets/app_card.dart';
import '../widgets/campus_hero_card.dart';
import '../widgets/opportunity_card.dart';
import '../widgets/responsive_grid.dart';
import '../widgets/section_header.dart';
import '../widgets/stat_tile.dart';
import '../widgets/status_badge.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.onNavigate,
    required this.onOpenDrive,
  });

  final ValueChanged<int> onNavigate;
  final ValueChanged<PlacementDrive> onOpenDrive;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final profile = DemoData.profile;
    final eligibleDrives = DemoData.drives
        .where((drive) => drive.eligibilityReasons(profile).isEmpty)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CampusHeroCard(
          name: profile.name.split(' ').first,
          programme: '${profile.programme} · ${profile.degreeLevel.name.toUpperCase()}',
          completeness: profile.completeness,
          onAction: () => onNavigate(1),
        ),
        const SizedBox(height: AppSpacing.xxl),
        SectionHeader(
          title: 'At a glance',
          subtitle: 'Your placement activity in one view',
        ),
        ResponsiveGrid(
          itemExtent: 142,
          maxColumns: 4,
          children: [
            StatTile(
              value: '${DemoData.applications.length}',
              label: 'Applications',
              icon: AppIcons.applications,
              tone: StatusTone.info,
              onTap: () => onNavigate(2),
            ),
            StatTile(
              value: '${DemoData.applications.where((a) => a.status == ApplicationStatus.interview).length}',
              label: 'Interviews',
              icon: AppIcons.calendar,
              tone: StatusTone.warning,
              onTap: () => onNavigate(2),
            ),
            StatTile(
              value: '${DemoData.applications.where((a) => a.status == ApplicationStatus.shortlisted).length}',
              label: 'Shortlisted',
              icon: AppIcons.checkFilled,
              tone: StatusTone.success,
              onTap: () => onNavigate(2),
            ),
            StatTile(
              value: '${eligibleDrives.length}',
              label: 'Eligible drives',
              icon: AppIcons.drives,
              tone: StatusTone.info,
              onTap: () => onNavigate(1),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xxl),
        SectionHeader(
          title: 'Recommended for you',
          subtitle: 'Matched to ${profile.programme} and your preferences',
          actionLabel: 'View all',
          onAction: () => onNavigate(1),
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
                mainAxisExtent: 232,
              ),
              itemCount: eligibleDrives.take(2).length,
              itemBuilder: (context, index) => OpportunityCard(
                drive: eligibleDrives[index],
                eligible: true,
                onTap: () => onOpenDrive(eligibleDrives[index]),
              ),
            );
          },
        ),
        const SizedBox(height: AppSpacing.xxl),
        SectionHeader(
          title: 'Your next steps',
          subtitle: 'Stay prepared and keep your profile current',
        ),
        ResponsiveGrid(
          itemExtent: 136,
          maxColumns: 2,
          children: [
            AppCard(
              onTap: () => onNavigate(3),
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
                        Text('Interview preparation', style: theme.textTheme.titleMedium),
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
              onTap: () => onNavigate(4),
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
                        Text('Student profile', style: theme.textTheme.titleMedium),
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
