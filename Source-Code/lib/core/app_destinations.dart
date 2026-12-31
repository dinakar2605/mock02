import 'package:flutter/material.dart';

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

/// Five primary CampusPlace destinations (Material 3 recommended range).
const List<AppDestination> appDestinations = [
  AppDestination(
    label: 'Home',
    icon: AppIcons.home,
    selectedIcon: AppIcons.homeSelected,
    title: 'CampusPlace',
    subtitle: 'Your placement overview',
  ),
  AppDestination(
    label: 'Drives',
    icon: AppIcons.drives,
    selectedIcon: AppIcons.drivesSelected,
    title: 'Placement Drives',
    subtitle: 'Opportunities across all degree streams',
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
];
