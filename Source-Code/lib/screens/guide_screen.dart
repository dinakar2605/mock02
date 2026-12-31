import 'package:material_ui/material_ui.dart';

import '../core/app_icons.dart';
import '../core/app_spacing.dart';
import '../core/demo_data.dart';
import '../models/prep_task.dart';
import '../theme/app_colors.dart';
import '../widgets/app_card.dart';
import '../widgets/responsive_grid.dart';
import '../widgets/section_header.dart';
import '../widgets/status_badge.dart';

/// Interview preparation hub and checklist.
class GuideScreen extends StatefulWidget {
  const GuideScreen({super.key});

  @override
  State<GuideScreen> createState() => _GuideScreenState();
}

class _GuideScreenState extends State<GuideScreen> {
  late final List<PrepTask> _tasks = List.of(DemoData.prepTasks);
  PrepCategory? _category;

  static const _filters = ['All', 'Aptitude', 'Technical', 'Resume', 'HR'];

  int get _completed => _tasks.where((task) => task.completed).length;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final progress = _completed / _tasks.length;
    final visibleTasks = _tasks.where(
      (task) => _category == null || task.category == _category,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Interview preparation',
          subtitle: 'Build confidence with a checklist tailored to your goals',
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
                  Icon(AppIcons.sparkle, color: scheme.onSecondaryContainer),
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
                  backgroundColor: scheme.onSecondaryContainer.withValues(alpha: 0.2),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Complete one focused task each day to stay interview-ready.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSecondaryContainer,
                ),
              ),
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
              final selected = (filter == 'All' && _category == null) ||
                  _category?.name.toLowerCase() == filter.toLowerCase();
              return FilterChip(
                label: Text(filter),
                selected: selected,
                showCheckmark: false,
                onSelected: (_) => setState(() {
                  _category = filter == 'All'
                      ? null
                      : PrepCategory.values.firstWhere(
                          (c) => c.name.toLowerCase() == filter.toLowerCase(),
                        );
                }),
              );
            },
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        ResponsiveGrid(
          itemExtent: 204,
          maxColumns: 2,
          children: [
            for (final task in visibleTasks)
              AppCard(
                onTap: () => setState(() {
                  final index = _tasks.indexWhere((t) => t.id == task.id);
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
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      task.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        decoration: task.completed ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(task.subtitle, style: theme.textTheme.bodySmall),
                    const Spacer(),
                    Row(
                      children: [
                        const Icon(AppIcons.schedule, size: 14),
                        const SizedBox(width: AppSpacing.xs),
                        Text('${task.estimatedMinutes} min', style: theme.textTheme.labelSmall),
                      ],
                    ),
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.xl),
        SectionHeader(
          title: 'Quick interview tips',
          subtitle: 'Practical habits that work across every degree stream',
        ),
        ResponsiveGrid(
          itemExtent: 140,
          maxColumns: 3,
          children: [
            _TipCard(
              icon: AppIcons.degree,
              title: 'Know your syllabus',
              body: 'Connect coursework and projects to the role you are applying for.',
            ),
            _TipCard(
              icon: AppIcons.lightbulb,
              title: 'Use clear examples',
              body: 'Structure answers with situation, action and measurable outcome.',
            ),
            _TipCard(
              icon: AppIcons.people,
              title: 'Ask thoughtful questions',
              body: 'Ask about team workflow, learning opportunities and next steps.',
            ),
          ],
        ),
      ],
    );
  }
}

class _TipCard extends StatelessWidget {
  const _TipCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: scheme.primary, size: 20),
          const SizedBox(height: AppSpacing.sm),
          Text(title, style: theme.textTheme.titleSmall),
          const SizedBox(height: AppSpacing.xxs),
          Expanded(
            child: Text(
              body,
              style: theme.textTheme.bodySmall,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
