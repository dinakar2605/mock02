import 'package:material_ui/material_ui.dart';

import '../core/app_icons.dart';
import '../core/app_spacing.dart';
import '../widgets/app_card.dart';
import '../widgets/section_header.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    required this.themeMode,
    required this.onThemeModeChanged,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _deadlineReminders = true;
  bool _applicationUpdates = true;
  bool _smartMatches = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Appearance',
          subtitle: 'Choose how CampusPlace looks on this device',
        ),
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(AppIcons.lightbulb),
                  const SizedBox(width: AppSpacing.md),
                  Text('Theme mode', style: theme.textTheme.titleMedium),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              SegmentedButton<ThemeMode>(
                segments: const [
                  ButtonSegment(
                    value: ThemeMode.system,
                    label: Text('System'),
                    icon: Icon(Icons.settings_brightness_outlined),
                  ),
                  ButtonSegment(
                    value: ThemeMode.light,
                    label: Text('Light'),
                    icon: Icon(Icons.light_mode_outlined),
                  ),
                  ButtonSegment(
                    value: ThemeMode.dark,
                    label: Text('Dark'),
                    icon: Icon(Icons.dark_mode_outlined),
                  ),
                ],
                selected: {widget.themeMode},
                onSelectionChanged: (selection) {
                  widget.onThemeModeChanged(selection.first);
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xxl),
        SectionHeader(
          title: 'Notifications & matching',
          subtitle: 'Local demo preferences stored on this device',
        ),
        AppCard(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Column(
            children: [
              SwitchListTile(
                title: const Text('Deadline reminders'),
                subtitle: const Text('Alert me before applications close'),
                value: _deadlineReminders,
                onChanged: (value) => setState(() => _deadlineReminders = value),
              ),
              const Divider(height: 1),
              SwitchListTile(
                title: const Text('Application status updates'),
                subtitle: const Text('Show changes to shortlists and interviews'),
                value: _applicationUpdates,
                onChanged: (value) => setState(() => _applicationUpdates = value),
              ),
              const Divider(height: 1),
              SwitchListTile(
                title: const Text('Stream-based recommendations'),
                subtitle: const Text('Highlight drives matching my degree programme'),
                value: _smartMatches,
                onChanged: (value) => setState(() => _smartMatches = value),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xxl),
        SectionHeader(title: 'Privacy & data'),
        AppCard(
          child: Row(
            children: [
              const Icon(AppIcons.shield),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Offline-first demo', style: theme.textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      'Profiles, drives and application status stay on your device. No account or paid service is required.',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        SectionHeader(title: 'About'),
        AppCard(
          child: Row(
            children: [
              const Icon(AppIcons.campus),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('CampusPlace', style: theme.textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      'All-degree placement app for Engineering, Arts, Science, Commerce, Management and all other UG & PG programmes.',
                      style: theme.textTheme.bodySmall,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text('Version 1.0.0 · Material 3', style: theme.textTheme.labelSmall),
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
