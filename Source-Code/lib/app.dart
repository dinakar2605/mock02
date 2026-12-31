import 'package:material_ui/material_ui.dart';

import 'core/app_destinations.dart';
import 'core/demo_data.dart';
import 'models/application_record.dart';
import 'models/placement_drive.dart';
import 'screens/applications_hub_screen.dart';
import 'screens/calculator_screen.dart';
import 'screens/companies_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/drives_screen.dart';
import 'screens/preparation_resources_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/app_shell.dart';
import 'widgets/placement_detail_sheet.dart';

class CampusPlaceApp extends StatefulWidget {
  const CampusPlaceApp({super.key});

  @override
  State<CampusPlaceApp> createState() => _CampusPlaceAppState();
}

class _CampusPlaceAppState extends State<CampusPlaceApp> {
  ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = 0;
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  late final Set<String> _savedDriveIds = {
    for (final record in DemoData.applications)
      if (record.status == ApplicationStatus.saved) record.driveId,
  };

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

  void _toggleSave(PlacementDrive drive) {
    setState(() {
      if (!_savedDriveIds.remove(drive.id)) {
        _savedDriveIds.add(drive.id);
      }
    });
  }

  void _openEligibility(PlacementDrive drive) {
    final context = _navigatorKey.currentContext;
    if (context == null) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CalculatorScreen(initialDrive: drive),
      ),
    );
  }

  void _showDriveDetails(PlacementDrive drive) {
    final context = _navigatorKey.currentContext;
    if (context == null) return;
    PlacementDetailSheet.show(
      context: context,
      drive: drive,
      profile: DemoData.profile,
      isSaved: _savedDriveIds.contains(drive.id),
      onToggleSave: () => _toggleSave(drive),
      onCheckEligibility: () => _openEligibility(drive),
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
        onShowDriveDetails: _showDriveDetails,
        savedDriveIds: _savedDriveIds,
        onToggleSave: _toggleSave,
      ),
      CompaniesScreen(
        onViewPlacements: () => _selectDestination(2),
      ),
      DrivesScreen(
        onOpenDrive: _openEligibility,
        onShowDriveDetails: _showDriveDetails,
        savedDriveIds: _savedDriveIds,
        onToggleSave: _toggleSave,
      ),
      ApplicationsHubScreen(
        savedDriveIds: _savedDriveIds,
        onToggleSave: _toggleSave,
        onOpenDrive: _openEligibility,
        onBrowseDrives: () => _selectDestination(2),
        onOpenPrep: () => _selectDestination(4),
      ),
      PreparationResourcesScreen(
        onOpenInterviews: () => _selectDestination(3),
      ),
      const ProfileScreen(),
      SettingsScreen(
        themeMode: _themeMode,
        onThemeModeChanged: (mode) => setState(() => _themeMode = mode),
      ),
    ];

    return MaterialApp(
      title: 'CampusPlace',
      navigatorKey: _navigatorKey,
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
