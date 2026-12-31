import 'package:material_ui/material_ui.dart';

import '../core/app_icons.dart';
import '../core/app_spacing.dart';
import '../core/demo_data.dart';
import '../models/application_record.dart';
import '../theme/app_colors.dart';
import '../widgets/app_card.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/responsive_grid.dart';
import '../widgets/section_header.dart';
import '../widgets/stat_tile.dart';
import '../widgets/status_badge.dart';

/// Dedicated application tracking screen with status filters and stage progress.
class ApplicationsTrackingScreen extends StatefulWidget {
  const ApplicationsTrackingScreen({
    super.key,
    this.onOpenRounds,
    this.onOpenInterviews,
    this.onOpenSaved,
  });

  final VoidCallback? onOpenRounds;
  final VoidCallback? onOpenInterviews;
  final VoidCallback? onOpenSaved;

  @override
  State<ApplicationsTrackingScreen> createState() =>
      _ApplicationsTrackingScreenState();
}

class _ApplicationsTrackingScreenState
    extends State<ApplicationsTrackingScreen> {
  final _searchController = TextEditingController();
  ApplicationStatus? _statusFilter;
  String _query = '';

  static const _filters = [
    'All',
    'Applied',
    'Shortlisted',
    'Interview',
    'Saved',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final applications = DemoData.applications;
    final records = applications.where((record) {
      final matchesStatus =
          _statusFilter == null || record.status == _statusFilter;
      final query = _query.trim().toLowerCase();
      final matchesQuery = query.isEmpty ||
          record.company.toLowerCase().contains(query) ||
          record.role.toLowerCase().contains(query);
      return matchesStatus && matchesQuery;
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Application tracking',
          subtitle: 'Follow every submission from saved to final decision',
        ),
        ResponsiveGrid(
          itemExtent: 156,
          maxColumns: 4,
          children: [
            StatTile(
              value: '${applications.length}',
              label: 'Total opportunities',
              icon: AppIcons.applications,
              tone: StatusTone.info,
              onTap: () => setState(() => _statusFilter = null),
            ),
            StatTile(
              value: '${applications.where((a) => a.status == ApplicationStatus.applied || a.status == ApplicationStatus.shortlisted).length}',
              label: 'In review',
              icon: AppIcons.schedule,
              tone: StatusTone.warning,
              onTap: () => setState(() => _statusFilter = ApplicationStatus.applied),
            ),
            StatTile(
              value: '${applications.where((a) => a.status == ApplicationStatus.interview).length}',
              label: 'Interviews',
              icon: AppIcons.calendar,
              tone: StatusTone.success,
              onTap: () => setState(() => _statusFilter = ApplicationStatus.interview),
            ),
            StatTile(
              value: '${applications.where((a) => a.status == ApplicationStatus.saved).length}',
              label: 'Saved for later',
              icon: AppIcons.bookmark,
              tone: StatusTone.neutral,
              onTap: () => setState(() => _statusFilter = ApplicationStatus.saved),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xl),
        TextField(
          controller: _searchController,
          onChanged: (value) => setState(() => _query = value),
          decoration: InputDecoration(
            hintText: 'Search company or role',
            prefixIcon: const Icon(AppIcons.search),
            suffixIcon: _query.isEmpty
                ? null
                : IconButton(
                    onPressed: () {
                      _searchController.clear();
                      setState(() => _query = '');
                    },
                    icon: const Icon(AppIcons.close),
                  ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        SizedBox(
          height: 40,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _filters.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.xs),
            itemBuilder: (context, index) {
              final filter = _filters[index];
              final selected = filter == 'All'
                  ? _statusFilter == null
                  : _statusFromName(filter) == _statusFilter;
              return FilterChip(
                label: Text(filter),
                selected: selected,
                showCheckmark: false,
                onSelected: (_) => setState(() {
                  _statusFilter =
                      filter == 'All' ? null : _statusFromName(filter);
                }),
              );
            },
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        if (records.isEmpty)
          EmptyStateView(
            icon: AppIcons.applications,
            title: 'No applications in this view',
            message: 'Clear the search or status filter to see all opportunities.',
            actionLabel: 'Show all',
            onAction: () {
              _searchController.clear();
              setState(() {
                _query = '';
                _statusFilter = null;
              });
            },
          )
        else
          ResponsiveGrid(
            itemExtent: 260,
            maxColumns: 2,
            children: [
              for (final record in records)
                _ApplicationCard(
                  record: record,
                  onOpenRounds: widget.onOpenRounds,
                  onOpenInterviews: widget.onOpenInterviews,
                ),
            ],
          ),
        const SizedBox(height: AppSpacing.xxl),
        SectionHeader(
          title: 'Related workspaces',
          subtitle: 'Jump straight to the next step in your placement journey',
        ),
        ResponsiveGrid(
          itemExtent: 112,
          maxColumns: 3,
          children: [
            _WorkspaceTile(
              icon: AppIcons.trend,
              title: 'Recruitment rounds',
              subtitle: 'Stage-by-stage selection progress',
              onTap: widget.onOpenRounds,
            ),
            _WorkspaceTile(
              icon: AppIcons.calendar,
              title: 'Interview schedules',
              subtitle: 'Dates, modes and venues',
              onTap: widget.onOpenInterviews,
            ),
            _WorkspaceTile(
              icon: AppIcons.bookmark,
              title: 'Saved opportunities',
              subtitle: 'Bookmarked drives and deadlines',
              onTap: widget.onOpenSaved,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xl),
        SectionHeader(
          title: 'Status guide',
          subtitle: 'How each milestone is recorded',
        ),
        ResponsiveGrid(
          itemExtent: 104,
          maxColumns: 3,
          children: [
            _StageGuide(
              label: 'Applied',
              tone: StatusTone.info,
              text: 'Submitted before the drive deadline.',
            ),
            _StageGuide(
              label: 'Shortlisted',
              tone: StatusTone.success,
              text: 'Cleared initial screening or test.',
            ),
            _StageGuide(
              label: 'Interview',
              tone: StatusTone.warning,
              text: 'Assessment or panel round scheduled.',
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          'Statuses are updated locally in this offline demo.',
          style: theme.textTheme.labelSmall,
        ),
      ],
    );
  }

  static ApplicationStatus? _statusFromName(String name) {
    return switch (name) {
      'Applied' => ApplicationStatus.applied,
      'Shortlisted' => ApplicationStatus.shortlisted,
      'Interview' => ApplicationStatus.interview,
      'Saved' => ApplicationStatus.saved,
      _ => null,
    };
  }
}

class _ApplicationCard extends StatelessWidget {
  const _ApplicationCard({
    required this.record,
    required this.onOpenRounds,
    required this.onOpenInterviews,
  });

  final ApplicationRecord record;
  final VoidCallback? onOpenRounds;
  final VoidCallback? onOpenInterviews;

  static const _stages = ['Saved', 'Applied', 'Shortlisted', 'Interview', 'Offer'];

  int get _stageIndex => switch (record.status) {
        ApplicationStatus.saved => 0,
        ApplicationStatus.applied => 1,
        ApplicationStatus.shortlisted => 2,
        ApplicationStatus.interview => 3,
        ApplicationStatus.offered => 4,
        ApplicationStatus.rejected => 2,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final toneColor = AppColors.statusColor(record.tone, theme.brightness);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Flexible(
                child: Text(
                  record.company,
                  style: theme.textTheme.labelLarge,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              StatusBadge(
                label: record.statusLabel,
                tone: record.tone,
                compact: true,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            record.role,
            style: theme.textTheme.titleMedium,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const Spacer(),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              for (var i = 0; i < _stages.length; i++) ...[
                if (i > 0)
                  Expanded(
                    child: Container(
                      height: 3,
                      color: i <= _stageIndex
                          ? toneColor
                          : theme.colorScheme.outlineVariant,
                    ),
                  ),
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i <= _stageIndex
                        ? toneColor
                        : theme.colorScheme.surfaceContainerHigh,
                    border: Border.all(
                      color: i <= _stageIndex
                          ? toneColor
                          : theme.colorScheme.outline,
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Stage: ${_stages[_stageIndex]} of ${_stages.last}',
            style: theme.textTheme.labelSmall,
          ),
          const Divider(height: AppSpacing.lg),
          Row(
            children: [
              Icon(
                AppIcons.schedule,
                size: 15,
                color: theme.colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Text(
                  record.updatedLabel,
                  style: theme.textTheme.bodySmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              if (onOpenRounds != null)
                TextButton(
                  onPressed: onOpenRounds,
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
                    minimumSize: const Size(0, 32),
                  ),
                  child: const Text('View rounds'),
                ),
              if (onOpenInterviews != null)
                TextButton(
                  onPressed: onOpenInterviews,
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
                    minimumSize: const Size(0, 32),
                  ),
                  child: const Text('Interviews'),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WorkspaceTile extends StatelessWidget {
  const _WorkspaceTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: scheme.primary, size: 20),
          const SizedBox(height: AppSpacing.sm),
          Text(
            title,
            style: theme.textTheme.titleSmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.xxs),
          Expanded(
            child: Text(
              subtitle,
              style: theme.textTheme.bodySmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _StageGuide extends StatelessWidget {
  const _StageGuide({
    required this.label,
    required this.tone,
    required this.text,
  });

  final String label;
  final StatusTone tone;
  final String text;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StatusBadge(label: label, tone: tone, compact: true),
          const SizedBox(height: AppSpacing.sm),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodySmall,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
