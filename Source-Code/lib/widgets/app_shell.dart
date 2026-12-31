import 'package:material_ui/material_ui.dart';

import '../core/app_destinations.dart';
import '../core/app_icons.dart';
import '../core/app_spacing.dart';
import '../core/demo_data.dart';

/// Responsive Material 3 navigation shell with animated page transitions.
///
/// * Compact (<600dp): bottom NavigationBar (5 primary destinations) plus
///   always-visible Profile and Settings actions in the app bar.
/// * Medium / expanded (>=600dp): NavigationRail with all 7 destinations.
/// * Pages live in a PageView so scrolling state is preserved while swiping
///   or animating between destinations.
class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
    required this.pages,
    this.destinations = appDestinations,
    this.onToggleTheme,
    this.isDark = false,
  });

  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final List<Widget> pages;
  final List<AppDestination> destinations;
  final VoidCallback? onToggleTheme;
  final bool isDark;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  static const Duration _transitionDuration = Duration(milliseconds: 320);
  static const Curve _transitionCurve = Curves.easeInOutCubic;

  late final PageController _pageController = PageController(
    initialPage: widget.selectedIndex.clamp(0, widget.pages.length - 1),
  );

  int _compactSelection = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant AppShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedIndex != oldWidget.selectedIndex &&
        _pageController.hasClients &&
        _pageController.page?.round() != widget.selectedIndex) {
      _animateTo(widget.selectedIndex);
    }
  }

  void _animateTo(int index) {
    final target = index.clamp(0, widget.pages.length - 1);
    if (_pageController.hasClients) {
      _pageController.animateToPage(
        target,
        duration: _transitionDuration,
        curve: _transitionCurve,
      );
    }
  }

  void _select(int index) {
    final target = index.clamp(0, widget.pages.length - 1);
    if (target < primaryDestinationCount) {
      _compactSelection = target;
    }
    widget.onDestinationSelected(target);
    _animateTo(target);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final compact = width < AppSpacing.compactBreakpoint;
    final scheme = Theme.of(context).colorScheme;
    final current = widget.destinations[
        widget.selectedIndex.clamp(0, widget.destinations.length - 1)];

    final compactNav = compact
        ? NavigationBar(
            selectedIndex: _compactSelection.clamp(
              0,
              primaryDestinationCount - 1,
            ),
            onDestinationSelected: _select,
            destinations: [
              for (final destination in widget.destinations.take(primaryDestinationCount))
                NavigationDestination(
                  icon: Icon(destination.icon),
                  selectedIcon: Icon(destination.selectedIcon),
                  label: destination.label,
                ),
            ],
          )
        : null;

    final content = Scaffold(
      backgroundColor: scheme.surface,
      appBar: AppBar(
        title: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          switchInCurve: Curves.easeOutCubic,
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.08),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          ),
          child: Column(
            key: ValueKey(current.title),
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
        ),
        actions: [
          if (widget.onToggleTheme != null)
            IconButton(
              tooltip: widget.isDark ? 'Switch to light theme' : 'Switch to dark theme',
              onPressed: widget.onToggleTheme,
              icon: Icon(
                widget.isDark
                    ? Icons.light_mode_outlined
                    : Icons.dark_mode_outlined,
              ),
            ),
          if (compact) ...[
            IconButton(
              tooltip: 'Student profile',
              onPressed: () => _select(profileDestinationIndex),
              icon: CircleAvatar(
                radius: 17,
                backgroundColor: widget.selectedIndex == profileDestinationIndex
                    ? scheme.primaryContainer
                    : scheme.surfaceContainerHigh,
                child: Text(
                  DemoData.profile.initials,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: widget.selectedIndex == profileDestinationIndex
                        ? scheme.onPrimaryContainer
                        : scheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
            IconButton(
              tooltip: 'Settings',
              onPressed: () => _select(settingsDestinationIndex),
              icon: Icon(
                widget.selectedIndex == settingsDestinationIndex
                    ? AppIcons.settingsSelected
                    : AppIcons.settings,
                color: widget.selectedIndex == settingsDestinationIndex
                    ? scheme.primary
                    : null,
              ),
            ),
          ],
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: SafeArea(
        top: false,
        child: PageView(
          controller: _pageController,
          onPageChanged: widget.onDestinationSelected,
          physics: const PageScrollPhysics(),
          children: [
            for (final page in widget.pages) _PageScaffold(child: page),
          ],
        ),
      ),
      bottomNavigationBar: compactNav,
    );

    if (compact) return content;

    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            extended: width >= AppSpacing.expandedBreakpoint,
            selectedIndex: widget.selectedIndex.clamp(
              0,
              widget.destinations.length - 1,
            ),
            onDestinationSelected: _select,
            leading: const Padding(
              padding: EdgeInsets.only(top: AppSpacing.lg, bottom: AppSpacing.md),
              child: Icon(AppIcons.campus, size: 28),
            ),
            destinations: [
              for (final destination in widget.destinations)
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

class _PageScaffold extends StatelessWidget {
  const _PageScaffold({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
        child: SingleChildScrollView(
          padding: AppSpacing.pagePadding(context),
          child: child,
        ),
      ),
    );
  }
}
