import 'package:material_ui/material_ui.dart';

/// Central CampusPlace colour tokens.
///
/// Uses Material 3 tonal palettes generated from a single seed so light and
/// dark surfaces, containers and on-colours always stay harmonious.
abstract final class AppColors {
  static const Color seed = Color(0xFF1B5E9E);
  static const Color secondarySeed = Color(0xFF0E8A8A);
  static const Color tertiarySeed = Color(0xFFD98A2B);

  static const Color success = Color(0xFF1B8A5A);
  static const Color warning = Color(0xFFC77700);
  static const Color info = Color(0xFF1B5E9E);
  static const Color danger = Color(0xFFC93B3B);

  static const Color surfaceTintLight = Color(0xFFEEF4FA);
  static const Color surfaceTintDark = Color(0xFF0E1724);

  static ColorScheme scheme(Brightness brightness) {
    final base = ColorScheme.fromSeed(
      seedColor: seed,
      secondary: secondarySeed,
      tertiary: tertiarySeed,
      brightness: brightness,
    );

    return base.copyWith(
      primary: brightness == Brightness.light
          ? const Color(0xFF154C82)
          : const Color(0xFF9EC8FF),
      onPrimary: brightness == Brightness.light
          ? Colors.white
          : const Color(0xFF002E59),
      primaryContainer: brightness == Brightness.light
          ? const Color(0xFFD8E8FF)
          : const Color(0xFF1D4B7A),
      onPrimaryContainer: brightness == Brightness.light
          ? const Color(0xFF002E59)
          : const Color(0xFFD8E8FF),
      secondary: brightness == Brightness.light
          ? const Color(0xFF0C6F72)
          : const Color(0xFF80D8D6),
      onSecondary: brightness == Brightness.light
          ? Colors.white
          : const Color(0xFF003B3D),
      secondaryContainer: brightness == Brightness.light
          ? const Color(0xFFC8F1EE)
          : const Color(0xFF135557),
      onSecondaryContainer: brightness == Brightness.light
          ? const Color(0xFF003B3D)
          : const Color(0xFFC8F1EE),
      tertiary: brightness == Brightness.light
          ? const Color(0xFFA65F0C)
          : const Color(0xFFF5C77E),
      surface: brightness == Brightness.light
          ? const Color(0xFFF7F9FC)
          : const Color(0xFF111827),
      onSurface: brightness == Brightness.light
          ? const Color(0xFF172130)
          : const Color(0xFFE6EDF7),
      surfaceContainerLowest: brightness == Brightness.light
          ? Colors.white
          : const Color(0xFF0B111C),
      surfaceContainerLow: brightness == Brightness.light
          ? const Color(0xFFF1F5FA)
          : const Color(0xFF161F2E),
      surfaceContainer: brightness == Brightness.light
          ? const Color(0xFFEBF1F8)
          : const Color(0xFF1B2637),
      surfaceContainerHigh: brightness == Brightness.light
          ? const Color(0xFFE5ECF5)
          : const Color(0xFF222F43),
      outline: brightness == Brightness.light
          ? const Color(0xFFCBD5E1)
          : const Color(0xFF3A485E),
      outlineVariant: brightness == Brightness.light
          ? const Color(0xFFE2E8F0)
          : const Color(0xFF2A3649),
    );
  }

  static Color statusColor(StatusTone tone, Brightness brightness) {
    final dark = brightness == Brightness.dark;
    switch (tone) {
      case StatusTone.success:
        return dark ? const Color(0xFF7DE0AE) : const Color(0xFF146B46);
      case StatusTone.warning:
        return dark ? const Color(0xFFF5C77E) : const Color(0xFF9A5900);
      case StatusTone.info:
        return dark ? const Color(0xFF9EC8FF) : const Color(0xFF154C82);
      case StatusTone.danger:
        return dark ? const Color(0xFFFFA8A8) : const Color(0xFFA82C2C);
      case StatusTone.neutral:
        return dark ? const Color(0xFFB7C4D6) : const Color(0xFF526075);
    }
  }

  static Color statusContainer(StatusTone tone, Brightness brightness) {
    final dark = brightness == Brightness.dark;
    switch (tone) {
      case StatusTone.success:
        return dark ? const Color(0xFF123D2E) : const Color(0xFFDDF5E9);
      case StatusTone.warning:
        return dark ? const Color(0xFF4A320C) : const Color(0xFFFDF0D5);
      case StatusTone.info:
        return dark ? const Color(0xFF1D3E66) : const Color(0xFFE1EEFF);
      case StatusTone.danger:
        return dark ? const Color(0xFF4E2020) : const Color(0xFFFDE5E5);
      case StatusTone.neutral:
        return dark ? const Color(0xFF263246) : const Color(0xFFEBF0F7);
    }
  }
}

enum StatusTone { success, warning, info, danger, neutral }
