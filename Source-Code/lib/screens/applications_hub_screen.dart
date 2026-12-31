import 'package:material_ui/material_ui.dart';

import '../core/app_spacing.dart';
import '../models/placement_drive.dart';
import 'applications_tracking_screen.dart';
import 'interview_schedules_screen.dart';
import 'recruitment_rounds_screen.dart';
import 'saved_opportunities_screen.dart';

/// Smooth workspace switcher for the four application-related screens.
class ApplicationsHubScreen extends StatefulWidget {
  const ApplicationsHubScreen({
    super.key,
    required this.savedDriveIds,
    required this.onToggleSave,
    required this.onOpenDrive,
    required this.onBrowseDrives,
    required this.onOpenPrep,
  });

  final Set<String> savedDriveIds;
  final ValueChanged<PlacementDrive> onToggleSave;
  final ValueChanged<PlacementDrive> onOpenDrive;
  final VoidCallback onBrowseDrives;
  final VoidCallback onOpenPrep;

  @override
  State<ApplicationsHubScreen> createState() => _ApplicationsHubScreenState();
}

class _ApplicationsHubScreenState extends State<ApplicationsHubScreen> {
  int _tab = 0;

  static const _tabs = ['Tracking', 'Rounds', 'Interviews', 'Saved'];

  void _selectTab(int index) {
    if (_tab != index) setState(() => _tab = index);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 42,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _tabs.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.xs),
            itemBuilder: (context, index) => FilterChip(
              label: Text(_tabs[index]),
              selected: _tab == index,
              showCheckmark: false,
              onSelected: (_) => _selectTab(index),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 260),
          switchInCurve: Curves.easeOutCubic,
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.03),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          ),
          child: KeyedSubtree(
            key: ValueKey(_tab),
            child: switch (_tab) {
              0 => ApplicationsTrackingScreen(
                  onOpenRounds: () => _selectTab(1),
                  onOpenInterviews: () => _selectTab(2),
                  onOpenSaved: () => _selectTab(3),
                ),
              1 => RecruitmentRoundsScreen(
                  onOpenInterviews: () => _selectTab(2),
                  onOpenPrep: widget.onOpenPrep,
                ),
              2 => InterviewSchedulesScreen(
                  onOpenPrep: widget.onOpenPrep,
                ),
              _ => SavedOpportunitiesScreen(
                  savedDriveIds: widget.savedDriveIds,
                  onToggleSave: widget.onToggleSave,
                  onOpenDrive: widget.onOpenDrive,
                  onBrowseDrives: widget.onBrowseDrives,
                ),
            },
          ),
        ),
      ],
    );
  }
}
