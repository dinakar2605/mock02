import 'package:material_ui/material_ui.dart';

import '../core/app_icons.dart';
import '../core/app_spacing.dart';
import '../core/demo_data.dart';
import '../models/placement_drive.dart';
import '../models/student_profile.dart';
import '../theme/app_colors.dart';
import '../widgets/app_card.dart';
import '../widgets/section_header.dart';
import '../widgets/status_badge.dart';

/// Eligibility check workspace (keeps the template's calculator_screen.dart
/// filename while serving CampusPlace's eligibility-checking workflow).
class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key, this.initialDrive});

  final PlacementDrive? initialDrive;

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  late PlacementDrive _drive = widget.initialDrive ?? DemoData.drives.first;

  @override
  void didUpdateWidget(covariant CalculatorScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialDrive != null && widget.initialDrive != oldWidget.initialDrive) {
      setState(() => _drive = widget.initialDrive!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final profile = DemoData.profile;
    final reasons = _drive.eligibilityReasons(profile);
    final eligible = reasons.isEmpty;

    final criteria = <_Criterion>[
      _Criterion(
        label: 'Degree level',
        expected: _drive.degreeLevels.map((l) => l == DegreeLevel.ug ? 'UG' : 'PG').join(' / '),
        actual: profile.degreeLevel == DegreeLevel.ug ? 'UG' : 'PG',
        met: _drive.degreeLevels.contains(profile.degreeLevel),
      ),
      _Criterion(
        label: 'Eligible programmes',
        expected: _drive.programmes.isEmpty ? 'All programmes' : _drive.programmes.join(', '),
        actual: profile.programme,
        met: _drive.streams.contains(profile.stream) ||
            _drive.programmes.contains(profile.programme) ||
            _drive.programmes.isEmpty,
      ),
      _Criterion(
        label: 'Minimum CGPA',
        expected: '${_drive.minCgpa} and above',
        actual: '${profile.cgpa}',
        met: profile.cgpa >= _drive.minCgpa,
      ),
      _Criterion(
        label: 'Active backlogs',
        expected: 'Up to ${_drive.maxBacklogs}',
        actual: '${profile.backlogs}',
        met: profile.backlogs <= _drive.maxBacklogs,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Eligibility check',
          subtitle: 'Transparent criteria against your student profile',
        ),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Choose a placement drive', style: theme.textTheme.titleMedium),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: [
                  for (final drive in DemoData.drives)
                    ChoiceChip(
                      label: Text('${drive.company} · ${drive.role.split(' ').first}'),
                      selected: drive.id == _drive.id,
                      onSelected: (_) => setState(() => _drive = drive),
                    ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(_drive.company, style: theme.textTheme.labelLarge),
                        const SizedBox(height: AppSpacing.xxs),
                        Text(_drive.role, style: theme.textTheme.headlineSmall),
                      ],
                    ),
                  ),
                  StatusBadge(
                    label: eligible ? 'You are eligible' : 'Not eligible',
                    tone: eligible ? StatusTone.success : StatusTone.warning,
                    icon: eligible ? AppIcons.checkFilled : AppIcons.warning,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              const Divider(height: 1),
              const SizedBox(height: AppSpacing.sm),
              for (final criterion in criteria) ...[
                _CriterionRow(criterion: criterion),
                const Divider(height: 1),
              ],
              const SizedBox(height: AppSpacing.md),
              if (reasons.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('What to improve', style: theme.textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.xs),
                    for (final reason in reasons)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                        child: Row(
                          children: [
                            Icon(
                              AppIcons.warning,
                              size: 16,
                              color: AppColors.statusColor(
                                StatusTone.warning,
                                theme.brightness,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            Expanded(child: Text(reason, style: theme.textTheme.bodyMedium)),
                          ],
                        ),
                      ),
                  ],
                )
              else
                Row(
                  children: [
                    Icon(
                      AppIcons.checkFilled,
                      color: AppColors.statusColor(StatusTone.success, theme.brightness),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        'Your profile meets every published criterion for this drive.',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        AppCard(
          child: Row(
            children: [
              const Icon(AppIcons.shield),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  'Eligibility is computed locally from your profile. Update your profile whenever your academics or skills change.',
                  style: theme.textTheme.bodySmall,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Criterion {
  const _Criterion({
    required this.label,
    required this.expected,
    required this.actual,
    required this.met,
  });

  final String label;
  final String expected;
  final String actual;
  final bool met;
}

class _CriterionRow extends StatelessWidget {
  const _CriterionRow({required this.criterion});

  final _Criterion criterion;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tone = criterion.met ? StatusTone.success : StatusTone.danger;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            criterion.met ? AppIcons.checkFilled : AppIcons.close,
            size: 20,
            color: AppColors.statusColor(tone, theme.brightness),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(criterion.label, style: theme.textTheme.titleMedium),
                const SizedBox(height: AppSpacing.xxs),
                Text('Required: ${criterion.expected}', style: theme.textTheme.bodySmall),
                Text('Your profile: ${criterion.actual}', style: theme.textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
