import 'package:material_ui/material_ui.dart';

import 'app_icons.dart';

class AppDestination {
  const AppDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.title,
    this.subtitle,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final String title;
  final String? subtitle;
}

/// Seven CampusPlace destinations.
/// Compact navigation shows the first five in the bottom bar and exposes
/// Profile (5) and Settings (6) as AppBar actions; wider layouts show all
/// seven in a NavigationRail.
const List<AppDestination> appDestinations = [
  AppDestination(
    label: 'Home',
    icon: AppIcons.home,
    selectedIcon: AppIcons.homeSelected,
    title: 'CampusPlace',
    subtitle: 'Your placement overview',
  ),
  AppDestination(
    label: 'Companies',
    icon: AppIcons.business,
    selectedIcon: AppIcons.businessSelected,
    title: 'Companies',
    subtitle: 'Hiring organisations across every degree stream',
  ),
  AppDestination(
    label: 'Placements',
    icon: AppIcons.drives,
    selectedIcon: AppIcons.drivesSelected,
    title: 'Placement Drives',
    subtitle: 'Opportunities across all degree programmes',
  ),
  AppDestination(
    label: 'Applications',
    icon: AppIcons.applications,
    selectedIcon: AppIcons.applicationsSelected,
    title: 'Applications',
    subtitle: 'Track every save, application and offer',
  ),
  AppDestination(
    label: 'Prep',
    icon: AppIcons.prep,
    selectedIcon: AppIcons.prepSelected,
    title: 'Interview Preparation',
    subtitle: 'Practice, checklists and readiness',
  ),
  AppDestination(
    label: 'Profile',
    icon: AppIcons.profile,
    selectedIcon: AppIcons.profileSelected,
    title: 'Student Profile',
    subtitle: 'Academic details and preferences',
  ),
  AppDestination(
    label: 'Settings',
    icon: AppIcons.settings,
    selectedIcon: AppIcons.settingsSelected,
    title: 'Settings',
    subtitle: 'Appearance, notifications and app information',
  ),
];

/// Number of primary destinations shown in the compact bottom bar.
const int primaryDestinationCount = 5;
const int profileDestinationIndex = 5;
const int settingsDestinationIndex = 6;
