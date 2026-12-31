import 'package:material_ui/material_ui.dart';

import '../core/app_icons.dart';
import '../core/app_spacing.dart';
import '../core/demo_data.dart';
import '../models/prep_resource.dart';
import '../models/prep_task.dart';
import '../theme/app_colors.dart';
import '../widgets/app_card.dart';
import '../widgets/responsive_grid.dart';
import '../widgets/section_header.dart';
import '../widgets/status_badge.dart';

/// Preparation resources library and interactive readiness checklist.
class PreparationResourcesScreen extends StatefulWidget {
  const PreparationResourcesScreen({super.key, this.onOpenInterviews});

  final VoidCallback? onOpenInterviews;

  @override
  State<PreparationResourcesScreen> createState() =>
      _PreparationResourcesScreenState();
}

class _PreparationResourcesScreenState
    extends State<PreparationResourcesScreen> {
  late final List<PrepTask> _tasks = List.of(DemoData.prepTasks);
  PrepCategory? _category;

  static const _filters = ['All', 'Aptitude', 'Technical', 'Resume', 'HR'];

  int get _completed => _tasks.where((task) => task.completed).length;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final progress = _completed / _tasks.length;
    final resources = DemoData.prepResources
        .where((resource) =>
            _category == null || resource.category == _category)
        .toList();
    final tasks =
        _tasks.where((task) => _category == null || task.category == _category);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Preparation resources',
          subtitle: 'Offline guides, practice sets and checklists for every degree',
        ),
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.xl),
          backgroundColor: scheme.secondaryContainer,
          borderColor: Colors.transparent,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(AppIcons.sparkle,
                      color: scheme.onSecondaryContainer),
                  const SizedBox(width: AppSpacing.sm),
                  Flexible(
                    child: Text(
                      'Readiness progress',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: scheme.onSecondaryContainer,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    '$_completed / ${_tasks.length} done',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: scheme.onSecondaryContainer,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              ClipRRect(
                borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 10,
                  color: scheme.onSecondaryContainer,
                  backgroundColor:
                      scheme.onSecondaryContainer.withValues(alpha: 0.2),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                '${DemoData.prepResources.length} curated resources · tailored for UG and PG streams',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSecondaryContainer,
                ),
              ),
              if (widget.onOpenInterviews != null) ...[
                const SizedBox(height: AppSpacing.md),
                FilledButton.tonalIcon(
                  onPressed: widget.onOpenInterviews,
                  style: FilledButton.styleFrom(
                    backgroundColor: scheme.surfaceContainerLowest,
                    foregroundColor: scheme.onSecondaryContainer,
                  ),
                  icon: const Icon(AppIcons.calendar, size: 18),
                  label: const Text('View interview schedules'),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        SizedBox(
          height: 40,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _filters.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.xs),
            itemBuilder: (context, index) {
              final filter = _filters[index];
              final selected = filter == 'All'
                  ? _category == null
                  : _category?.name.toLowerCase() == filter.toLowerCase();
              return FilterChip(
                label: Text(filter),
                selected: selected,
                showCheckmark: false,
                onSelected: (_) => setState(() {
                  _category = filter == 'All'
                      ? null
                      : PrepCategory.values.firstWhere(
                          (category) =>
                              category.name.toLowerCase() == filter.toLowerCase(),
                        );
                }),
              );
            },
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        SectionHeader(
          title: 'Study & practice library',
          subtitle: 'Pick a format that fits your schedule',
        ),
        ResponsiveGrid(
          itemExtent: 224,
          maxColumns: 2,
          children: [
            for (final resource in resources) _ResourceCard(resource: resource),
          ],
        ),
        const SizedBox(height: AppSpacing.xxl),
        SectionHeader(
          title: 'My preparation checklist',
          subtitle: 'Tap a card to mark it complete',
        ),
        ResponsiveGrid(
          itemExtent: 176,
          maxColumns: 2,
          children: [
            for (final task in tasks)
              _ChecklistCard(
                task: task,
                onToggle: () => setState(() {
                  final index = _tasks.indexWhere((item) => item.id == task.id);
                  if (index >= 0) {
                    _tasks[index] = PrepTask(
                      id: task.id,
                      category: task.category,
                      title: task.title,
                      subtitle: task.subtitle,
                      estimatedMinutes: task.estimatedMinutes,
                      completed: !task.completed,
                    );
                  }
                }),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.xl),
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(AppIcons.lightbulb),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Every stream counts',
                      style: theme.textTheme.titleSmall,
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      'These resources work for Engineering, Arts, Science, Commerce, Management, Law, Pharmacy, Education and other UG/PG programmes.',
                      style: theme.textTheme.bodySmall,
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

class _ResourceCard extends StatelessWidget {
  const _ResourceCard({required this.resource});

  final PrepResource resource;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xxs,
            children: [
              StatusBadge(
                label: resource.formatLabel,
                tone: resource.tone,
                compact: true,
              ),
              StatusBadge(
                label: resource.category.name.toUpperCase(),
                tone: StatusTone.neutral,
                compact: true,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            resource.title,
            style: theme.textTheme.titleMedium,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            resource.subtitle,
            style: theme.textTheme.labelMedium?.copyWith(
              color: scheme.primary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const Spacer(),
          const Divider(height: 1),
          const SizedBox(height: AppSpacing.sm),
          Text(
            resource.description,
            style: theme.textTheme.bodySmall,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              const Icon(AppIcons.schedule, size: 14),
              const SizedBox(width: AppSpacing.xxs),
              Text(
                '${resource.estimatedMinutes} min',
                style: theme.textTheme.labelSmall,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  resource.streamLabel,
                  style: theme.textTheme.labelSmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ChecklistCard extends StatelessWidget {
  const _ChecklistCard({
    required this.task,
    required this.onToggle,
  });

  final PrepTask task;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return AppCard(
      onTap: onToggle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              StatusBadge(
                label: task.categoryLabel,
                tone: task.tone,
                compact: true,
              ),
              const Spacer(),
              Icon(
                task.completed
                    ? AppIcons.checkFilled
                    : Icons.radio_button_unchecked_rounded,
                size: 22,
                color: task.completed
                    ? AppColors.statusColor(StatusTone.success, theme.brightness)
                    : scheme.onSurfaceVariant,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            task.title,
            style: theme.textTheme.titleSmall?.copyWith(
              decoration: task.completed ? TextDecoration.lineThrough : null,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.xxs),
          Expanded(
            child: Text(
              task.subtitle,
              style: theme.textTheme.bodySmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            '${task.estimatedMinutes} min',
            style: theme.textTheme.labelSmall,
          ),
        ],
      ),
    );
  }
}
