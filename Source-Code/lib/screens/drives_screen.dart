import 'package:material_ui/material_ui.dart';

import '../core/app_icons.dart';
import '../core/app_spacing.dart';
import '../core/demo_data.dart';
import '../models/placement_drive.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/opportunity_card.dart';
import '../widgets/placement_detail_sheet.dart';
import '../widgets/section_header.dart';

class DrivesScreen extends StatefulWidget {
  const DrivesScreen({
    super.key,
    required this.onOpenDrive,
    this.onShowDriveDetails,
    this.savedDriveIds,
    this.onToggleSave,
  });

  final ValueChanged<PlacementDrive> onOpenDrive;
  final ValueChanged<PlacementDrive>? onShowDriveDetails;
  final Set<String>? savedDriveIds;
  final ValueChanged<PlacementDrive>? onToggleSave;

  @override
  State<DrivesScreen> createState() => _DrivesScreenState();
}

class _DrivesScreenState extends State<DrivesScreen> {
  final _searchController = TextEditingController();
  String _query = '';
  String _filter = 'All';

  static const _filters = ['All', 'Eligible', 'Engineering', 'Arts', 'Science', 'Commerce'];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final profile = DemoData.profile;
    final matching = DemoData.drives.where((drive) {
      final query = _query.trim().toLowerCase();
      final matchesQuery = query.isEmpty ||
          drive.company.toLowerCase().contains(query) ||
          drive.role.toLowerCase().contains(query) ||
          drive.streams.any((s) => s.toLowerCase().contains(query));
      final eligible = drive.eligibilityReasons(profile).isEmpty;
      final matchesFilter = switch (_filter) {
        'All' => true,
        'Eligible' => eligible,
        _ => drive.streams.contains(_filter),
      };
      return matchesQuery && matchesFilter;
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Find your next opportunity',
          subtitle: 'Campus drives, jobs and internships across all degree programmes',
        ),
        const SizedBox(height: AppSpacing.sm),
        TextField(
          controller: _searchController,
          onChanged: (value) => setState(() => _query = value),
          decoration: InputDecoration(
            hintText: 'Search company, role or stream',
            prefixIcon: const Icon(AppIcons.search),
            suffixIcon: _query.isEmpty
                ? null
                : IconButton(
                    onPressed: () {
                      _searchController.clear();
                      setState(() => _query = '');
                    },
                    icon: const Icon(AppIcons.close),
                  ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        SizedBox(
          height: 40,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _filters.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.xs),
            itemBuilder: (context, index) {
              final filter = _filters[index];
              final selected = _filter == filter;
              return FilterChip(
                label: Text(filter),
                selected: selected,
                showCheckmark: false,
                onSelected: (_) => setState(() => _filter = filter),
              );
            },
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        if (matching.isEmpty)
          EmptyStateView(
            icon: AppIcons.search,
            title: 'No drives match your filters',
            message: 'Try another keyword or switch back to All drives.',
            actionLabel: 'Clear filters',
            onAction: () {
              _searchController.clear();
              setState(() {
                _query = '';
                _filter = 'All';
              });
            },
          )
        else
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = AppSpacing.gridColumns(constraints.maxWidth, max: 2);
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: AppSpacing.md,
                  mainAxisSpacing: AppSpacing.md,
                  mainAxisExtent: 420,
                ),
                itemCount: matching.length,
                itemBuilder: (context, index) {
                  final drive = matching[index];
                  final saved = widget.savedDriveIds?.contains(drive.id) ?? false;
                  return OpportunityCard(
                    drive: drive,
                    eligible: drive.eligibilityReasons(profile).isEmpty,
                    bookmarked: saved,
                    onBookmark: widget.onToggleSave == null
                        ? null
                        : () => widget.onToggleSave!(drive),
                    onTap: () {
                      if (widget.onShowDriveDetails != null) {
                        widget.onShowDriveDetails!(drive);
                        return;
                      }
                      PlacementDetailSheet.show(
                        context: context,
                        drive: drive,
                        profile: profile,
                        isSaved: saved,
                        onToggleSave: widget.onToggleSave == null
                            ? null
                            : () => widget.onToggleSave!(drive),
                        onCheckEligibility: () => widget.onOpenDrive(drive),
                      );
                    },
                  );
                },
              );
            },
          ),
      ],
    );
  }
}
