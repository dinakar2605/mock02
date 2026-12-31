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
import '../widgets/status_badge.dart';

/// Application tracking and status history.
class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  ApplicationStatus? _statusFilter;
  static const _filters = ['All', 'Applied', 'Shortlisted', 'Interview', 'Saved'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final records = DemoData.applications.where((record) {
      if (_statusFilter == null) return true;
      return record.status == _statusFilter;
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Application tracker',
          subtitle: 'Follow every opportunity from saved to offer',
        ),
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
                  : statusFromName(filter) == _statusFilter;
              return FilterChip(
                label: Text(filter),
                selected: selected,
                showCheckmark: false,
                onSelected: (_) => setState(() {
                  _statusFilter = filter == 'All' ? null : statusFromName(filter);
                }),
              );
            },
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        if (records.isEmpty)
          EmptyStateView(
            icon: AppIcons.applications,
            title: 'Nothing in this stage yet',
            message: 'Applications you save or submit will appear here with status updates.',
            actionLabel: 'Show all',
            onAction: () => setState(() => _statusFilter = null),
          )
        else
          ResponsiveGrid(
            itemExtent: 176,
            maxColumns: 2,
            children: [
              for (final record in records)
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              record.company,
                              style: theme.textTheme.labelLarge,
                            ),
                          ),
                          StatusBadge(
                            label: record.statusLabel,
                            tone: record.tone,
                            compact: true,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(record.role, style: theme.textTheme.titleMedium),
                      const Spacer(),
                      const Divider(height: 1),
                      const SizedBox(height: AppSpacing.sm),
                      Row(
                        children: [
                          Icon(
                            AppIcons.schedule,
                            size: 15,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Text(record.updatedLabel, style: theme.textTheme.bodySmall),
                        ],
                      ),
                    ],
                  ),
                ),
            ],
          ),
        const SizedBox(height: AppSpacing.xl),
        SectionHeader(
          title: 'Stage guide',
          subtitle: 'What each status means in your placement journey',
        ),
        ResponsiveGrid(
          itemExtent: 96,
          maxColumns: 3,
          children: [
            _StageCard(
              label: 'Saved',
              tone: StatusTone.neutral,
              text: 'Shortlisted by you, not yet submitted.',
            ),
            _StageCard(
              label: 'Applied',
              tone: StatusTone.info,
              text: 'Submission recorded for the drive.',
            ),
            _StageCard(
              label: 'Interview',
              tone: StatusTone.warning,
              text: 'Assessment or interview scheduled.',
            ),
          ],
        ),
      ],
    );
  }

  static ApplicationStatus? statusFromName(String name) {
    switch (name) {
      case 'Applied':
        return ApplicationStatus.applied;
      case 'Shortlisted':
        return ApplicationStatus.shortlisted;
      case 'Interview':
        return ApplicationStatus.interview;
      case 'Saved':
        return ApplicationStatus.saved;
      default:
        return null;
    }
  }
}

class _StageCard extends StatelessWidget {
  const _StageCard({
    required this.label,
    required this.tone,
    required this.text,
  });

  final String label;
  final StatusTone tone;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StatusBadge(label: label, tone: tone, compact: true),
          const SizedBox(height: AppSpacing.sm),
          Text(text, style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }
}
