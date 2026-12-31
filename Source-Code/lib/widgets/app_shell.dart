import 'package:flutter/material.dart';

import '../core/app_destinations.dart';
import '../core/app_icons.dart';
import '../core/app_spacing.dart';
import '../core/demo_data.dart';

/// Responsive Material 3 navigation shell.
///
/// * Compact (<600dp): bottom NavigationBar
/// * Medium / expanded (>=600dp): extended NavigationRail + centred content
class AppShell extends StatelessWidget {
  const AppShell({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
    required this.child,
    this.destinations = appDestinations,
    this.onToggleTheme,
    this.isDark = false,
  });

  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final Widget child;
  final List<AppDestination> destinations;
  final VoidCallback? onToggleTheme;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final compact = width < AppSpacing.compactBreakpoint;
    final current = destinations[selectedIndex.clamp(0, destinations.length - 1)];

    final content = Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(current.title),
            if (current.subtitle != null)
              Text(
                current.subtitle!,
                style: Theme.of(context).textTheme.bodySmall,
              ),
          ],
        ),
        actions: [
          if (onToggleTheme != null)
            IconButton(
              tooltip: isDark ? 'Switch to light theme' : 'Switch to dark theme',
              onPressed: onToggleTheme,
              icon: Icon(isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
            ),
          IconButton(
            tooltip: 'Student profile',
            onPressed: () => onDestinationSelected(4.clamp(0, destinations.length - 1)),
            icon: const CircleAvatar(
              radius: 17,
              child: Text(
                DemoData.profile.initials,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
            child: SingleChildScrollView(
              padding: AppSpacing.pagePadding(context),
              child: child,
            ),
          ),
        ),
      ),
      bottomNavigationBar: compact
          ? NavigationBar(
              selectedIndex: selectedIndex,
              onDestinationSelected: onDestinationSelected,
              destinations: [
                for (final destination in destinations)
                  NavigationDestination(
                    icon: Icon(destination.icon),
                    selectedIcon: Icon(destination.selectedIcon),
                    label: destination.label,
                  ),
              ],
            )
          : null,
    );

    if (compact) return content;

    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            extended: width >= AppSpacing.expandedBreakpoint,
            selectedIndex: selectedIndex,
            onDestinationSelected: onDestinationSelected,
            leading: const Padding(
              padding: EdgeInsets.only(top: AppSpacing.lg, bottom: AppSpacing.md),
              child: Icon(AppIcons.campus, size: 28),
            ),
            destinations: [
              for (final destination in destinations)
                NavigationRailDestination(
                  icon: Icon(destination.icon),
                  selectedIcon: Icon(destination.selectedIcon),
                  label: Text(destination.label),
                ),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(child: content),
        ],
      ),
    );
  }
}
