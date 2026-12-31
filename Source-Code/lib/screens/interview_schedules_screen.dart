import 'package:material_ui/material_ui.dart';

import '../core/app_icons.dart';
import '../core/app_spacing.dart';
import '../core/demo_data.dart';
import '../models/interview_schedule.dart';
import '../theme/app_colors.dart';
import '../widgets/app_card.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/interview_schedule_card.dart';
import '../widgets/responsive_grid.dart';
import '../widgets/section_header.dart';
import '../widgets/status_badge.dart';

/// Dedicated interview schedule with mode filters and an interview-day checklist.
class InterviewSchedulesScreen extends StatefulWidget {
  const InterviewSchedulesScreen({
    super.key,
    required this.onOpenPrep,
  });

  final VoidCallback onOpenPrep;

  @override
  State<InterviewSchedulesScreen> createState() =>
      _InterviewSchedulesScreenState();
}

class _InterviewSchedulesScreenState extends State<InterviewSchedulesScreen> {
  InterviewMode? _mode;
  bool _upcomingOnly = true;
  late final List<String> _checklistItems = List.of(_defaultChecklist);
  late final Set<int> _checked = {0};

  static const _defaultChecklist = [
    'Carry an updated resume and college ID',
    'Check the video link or interview venue',
    'Revise your project and coursework examples',
    'Prepare two questions about the team or role',
    'Keep a notebook and pen ready for notes',
  ];

  static const _modeFilters = ['All', 'Online', 'On-campus', 'Phone'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final interviews = DemoData.interviews;
    final upcoming = interviews
        .where((interview) => interview.daysUntil() >= 0)
        .toList()
      ..sort((a, b) => a.startsAt.compareTo(b.startsAt));
    final next = upcoming.isNotEmpty ? upcoming.first : null;
    final visible = interviews.where((interview) {
      final matchesMode = _mode == null || interview.mode == _mode;
      final matchesDate = !_upcomingOnly || interview.daysUntil() >= 0;
      return matchesMode && matchesDate;
    }).toList()
      ..sort((a, b) => a.startsAt.compareTo(b.startsAt));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Interview schedules',
          subtitle: 'Confirmed rounds, modes, venues and readiness reminders',
        ),
        if (next != null)
          AppCard(
            padding: const EdgeInsets.all(AppSpacing.xl),
            backgroundColor: scheme.primaryContainer,
            borderColor: Colors.transparent,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(AppIcons.calendar, color: scheme.onPrimaryContainer),
                    const SizedBox(width: AppSpacing.sm),
                    Flexible(
                      child: Text(
                        'Next interview',
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: scheme.onPrimaryContainer,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    StatusBadge(
                      label: _countdown(next),
                      tone: StatusTone.warning,
                      compact: true,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  '${next.company} · ${next.round}',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: scheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  '${next.dateLabel} at ${next.timeLabel} · ${next.modeLabel} · ${next.location}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                FilledButton.tonalIcon(
                  onPressed: widget.onOpenPrep,
                  style: FilledButton.styleFrom(
                    backgroundColor: scheme.surfaceContainerLowest,
                    foregroundColor: scheme.onPrimaryContainer,
                  ),
                  icon: const Icon(AppIcons.prep, size: 18),
                  label: const Text('Open preparation resources'),
                ),
              ],
            ),
          ),
        const SizedBox(height: AppSpacing.xl),
        SizedBox(
          height: 40,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _modeFilters.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.xs),
            itemBuilder: (context, index) {
              final filter = _modeFilters[index];
              final selected = filter == 'All'
                  ? _mode == null
                  : _mode?.name.toLowerCase() == filter.toLowerCase();
              return FilterChip(
                label: Text(filter),
                selected: selected,
                showCheckmark: false,
                onSelected: (_) => setState(() {
                  _mode = filter == 'All'
                      ? null
                      : InterviewMode.values.firstWhere(
                          (mode) => mode.name.toLowerCase() == filter.toLowerCase(),
                        );
                }),
              );
            },
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        FilterChip(
          label: const Text('Upcoming only'),
          selected: _upcomingOnly,
          showCheckmark: false,
          onSelected: (value) => setState(() => _upcomingOnly = value),
        ),
        const SizedBox(height: AppSpacing.lg),
        if (visible.isEmpty)
          EmptyStateView(
            icon: AppIcons.calendar,
            title: 'No interviews in this view',
            message: 'Try another interview mode or include all scheduled dates.',
            actionLabel: 'Reset filters',
            onAction: () => setState(() {
              _mode = null;
              _upcomingOnly = false;
            }),
          )
        else
          ResponsiveGrid(
            itemExtent: 356,
            maxColumns: 2,
            children: [
              for (final interview in visible)
                InterviewScheduleCard(
                  interview: interview,
                  onPrepare: widget.onOpenPrep,
                ),
            ],
          ),
        const SizedBox(height: AppSpacing.xxl),
        SectionHeader(
          title: 'Interview day checklist',
          subtitle: '${_checked.length} of ${_checklistItems.length} ready',
        ),
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            children: [
              for (var i = 0; i < _checklistItems.length; i++) ...[
                if (i > 0) const Divider(height: 1),
                CheckboxListTile(
                  value: _checked.contains(i),
                  onChanged: (selected) => setState(() {
                    if (selected == true) {
                      _checked.add(i);
                    } else {
                      _checked.remove(i);
                    }
                  }),
                  title: Text(
                    _checklistItems[i],
                    style: theme.textTheme.bodyMedium?.copyWith(
                      decoration: _checked.contains(i)
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          'Checklist progress is kept locally on this device.',
          style: theme.textTheme.labelSmall?.copyWith(
            color: AppColors.statusColor(StatusTone.neutral, theme.brightness),
          ),
        ),
      ],
    );
  }

  static String _countdown(InterviewSchedule interview) {
    final days = interview.daysUntil();
    if (days == 0) return 'Today';
    if (days == 1) return 'Tomorrow';
    return 'In $days days';
  }
}
