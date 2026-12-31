import 'package:material_ui/material_ui.dart';

import 'core/app_destinations.dart';
import 'models/placement_drive.dart';
import 'screens/calculator_screen.dart';
import 'screens/companies_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/drives_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/history_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/app_shell.dart';

class CampusPlaceApp extends StatefulWidget {
  const CampusPlaceApp({super.key});

  @override
  State<CampusPlaceApp> createState() => _CampusPlaceAppState();
}

class _CampusPlaceAppState extends State<CampusPlaceApp> {
  ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = 0;

  void _selectDestination(int index) {
    if (_selectedIndex != index) {
      setState(() => _selectedIndex = index);
    }
  }

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  void _openEligibility(PlacementDrive drive) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CalculatorScreen(initialDrive: drive),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final brightness = MediaQuery.platformBrightnessOf(context);
    final isDark = _themeMode == ThemeMode.dark ||
        (_themeMode == ThemeMode.system && brightness == Brightness.dark);

    final pages = <Widget>[
      DashboardScreen(
        onNavigate: _selectDestination,
        onOpenDrive: _openEligibility,
      ),
      CompaniesScreen(
        onViewPlacements: () => _selectDestination(2),
      ),
      DrivesScreen(onOpenDrive: _openEligibility),
      const HistoryScreen(),
      const GuideScreen(),
      const ProfileScreen(),
      SettingsScreen(
        themeMode: _themeMode,
        onThemeModeChanged: (mode) => setState(() => _themeMode = mode),
      ),
    ];

    return MaterialApp(
      title: 'CampusPlace',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: AppShell(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _selectDestination,
        onToggleTheme: _toggleTheme,
        isDark: isDark,
        destinations: appDestinations,
        pages: pages,
      ),
    );
  }
}
