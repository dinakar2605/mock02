import 'package:material_ui/material_ui.dart';

import '../core/app_icons.dart';
import '../core/app_spacing.dart';
import '../core/demo_data.dart';
import '../models/student_profile.dart';
import '../theme/app_colors.dart';
import '../widgets/app_card.dart';
import '../widgets/responsive_grid.dart';
import '../widgets/section_header.dart';
import '../widgets/status_badge.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _editing = false;
  final _nameController = TextEditingController(text: DemoData.profile.name);
  final _programmeController = TextEditingController(
    text: DemoData.profile.programme,
  );
  final _cgpaController = TextEditingController(
    text: DemoData.profile.cgpa.toStringAsFixed(1),
  );

  @override
  void dispose() {
    _nameController.dispose();
    _programmeController.dispose();
    _cgpaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final profile = DemoData.profile;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Student profile',
          subtitle: 'Your academic identity used for eligibility matching',
          actionLabel: _editing ? 'Cancel' : 'Edit details',
          onAction: () => setState(() => _editing = !_editing),
        ),
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 34,
                backgroundColor: scheme.primaryContainer,
                child: Text(
                  profile.initials,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: scheme.onPrimaryContainer,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(profile.name, style: theme.textTheme.headlineSmall),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      '${profile.programme} · Batch ${profile.batch}',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: AppSpacing.xs,
                      runSpacing: AppSpacing.xs,
                      children: [
                        StatusBadge(
                          label: profile.degreeLevel == DegreeLevel.ug ? 'UG' : 'PG',
                          tone: StatusTone.info,
                          compact: true,
                        ),
                        StatusBadge(
                          label: profile.resumeReady ? 'Resume ready' : 'Add resume',
                          tone: profile.resumeReady
                              ? StatusTone.success
                              : StatusTone.warning,
                          icon: profile.resumeReady
                              ? AppIcons.check
                              : AppIcons.warning,
                          compact: true,
                        ),
                        StatusBadge(
                          label: '${profile.completeness}% complete',
                          tone: StatusTone.neutral,
                          compact: true,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        if (_editing) ...[
          SectionHeader(title: 'Edit profile', subtitle: 'Fields are validated before saving'),
          AppCard(
            child: Column(
              children: [
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Full name'),
                ),
                const SizedBox(height: AppSpacing.md),
                TextField(
                  controller: _programmeController,
                  decoration: const InputDecoration(labelText: 'Programme'),
                ),
                const SizedBox(height: AppSpacing.md),
                TextField(
                  controller: _cgpaController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'CGPA'),
                ),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  children: [
                    FilledButton(
                      onPressed: () => setState(() => _editing = false),
                      child: const Text('Save changes'),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    OutlinedButton(
                      onPressed: () => setState(() => _editing = false),
                      child: const Text('Cancel'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
        ],
        SectionHeader(
          title: 'Academic details',
          subtitle: 'Shared with placement criteria checks',
        ),
        ResponsiveGrid(
          itemExtent: 128,
          maxColumns: 4,
          children: [
            _DetailTile(
              icon: AppIcons.degree,
              label: 'Stream',
              value: profile.stream,
            ),
            _DetailTile(
              icon: AppIcons.campus,
              label: 'Degree level',
              value: profile.degreeLevel == DegreeLevel.ug ? 'Undergraduate' : 'Postgraduate',
            ),
            _DetailTile(
              icon: AppIcons.trend,
              label: 'CGPA',
              value: profile.cgpa.toStringAsFixed(1),
            ),
            _DetailTile(
              icon: AppIcons.calendar,
              label: 'Batch',
              value: profile.batch,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xl),
        SectionHeader(
          title: 'Skills & preferences',
          subtitle: 'Used to recommend relevant drives',
        ),
        ResponsiveGrid(
          itemExtent: 168,
          maxColumns: 2,
          children: [
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Skills', style: theme.textTheme.titleMedium),
                  const SizedBox(height: AppSpacing.md),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: [
                      for (final skill in profile.skills)
                        StatusBadge(
                          label: skill,
                          tone: StatusTone.info,
                          compact: true,
                        ),
                    ],
                  ),
                ],
              ),
            ),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Preferred locations', style: theme.textTheme.titleMedium),
                  const SizedBox(height: AppSpacing.md),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: [
                      for (final location in profile.preferredLocations)
                        StatusBadge(
                          label: location,
                          tone: StatusTone.neutral,
                          icon: AppIcons.location,
                          compact: true,
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _DetailTile extends StatelessWidget {
  const _DetailTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: scheme.primary),
          const Spacer(),
          Text(
            value,
            style: theme.textTheme.titleMedium,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(label, style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }
}
