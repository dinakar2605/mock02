import 'package:material_ui/material_ui.dart';

/// Layout tokens used across CampusPlace screens and widgets.
abstract final class AppSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;

  static const double radiusXs = 6;
  static const double radiusSm = 10;
  static const double radiusMd = 14;
  static const double radiusLg = 20;
  static const double radiusXl = 28;
  static const double radiusPill = 999;

  static const double maxContentWidth = 1160;
  static const double compactBreakpoint = 600;
  static const double expandedBreakpoint = 960;

  /// Responsive content padding.
  static EdgeInsets pagePadding(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final horizontal = width >= expandedBreakpoint
        ? xxl
        : width >= compactBreakpoint
            ? xl
            : md;
    return EdgeInsets.symmetric(horizontal: horizontal, vertical: lg);
  }

  /// Number of grid columns for the available width.
  static int gridColumns(double width, {int max = 3}) {
    final fitted = (width / 260).floor().clamp(1, max);
    return fitted;
  }
}
