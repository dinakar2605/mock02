import 'package:material_ui/material_ui.dart';

import '../core/app_icons.dart';
import '../core/app_spacing.dart';
import '../core/demo_data.dart';
import '../models/company.dart';
import '../theme/app_colors.dart';
import '../widgets/app_card.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/responsive_grid.dart';
import '../widgets/section_header.dart';
import '../widgets/status_badge.dart';

class CompaniesScreen extends StatefulWidget {
  const CompaniesScreen({super.key, required this.onViewPlacements});

  final VoidCallback onViewPlacements;

  @override
  State<CompaniesScreen> createState() => _CompaniesScreenState();
}

class _CompaniesScreenState extends State<CompaniesScreen> {
  final _searchController = TextEditingController();
  String _query = '';
  String _streamFilter = 'All';

  static const _streamFilters = [
    'All',
    'Engineering',
    'Arts',
    'Science',
    'Commerce',
    'Management',
    'Pharmacy',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final companies = DemoData.companies.where((company) {
      final query = _query.trim().toLowerCase();
      final matchesQuery = query.isEmpty ||
          company.name.toLowerCase().contains(query) ||
          company.sector.toLowerCase().contains(query) ||
          company.hiringStreams.any((s) => s.toLowerCase().contains(query));
      final matchesStream = _streamFilter == 'All' ||
          company.hiringStreams.contains(_streamFilter);
      return matchesQuery && matchesStream;
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Companies hiring on campus',
          subtitle: 'Organisations recruiting across UG and PG degree streams',
        ),
        TextField(
          controller: _searchController,
          onChanged: (value) => setState(() => _query = value),
          decoration: InputDecoration(
            hintText: 'Search company, sector or stream',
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
            itemCount: _streamFilters.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.xs),
            itemBuilder: (context, index) {
              final filter = _streamFilters[index];
              return FilterChip(
                label: Text(filter),
                selected: _streamFilter == filter,
                showCheckmark: false,
                onSelected: (_) => setState(() => _streamFilter = filter),
              );
            },
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        if (companies.isEmpty)
          EmptyStateView(
            icon: AppIcons.business,
            title: 'No companies found',
            message: 'Try another keyword or reset the stream filter.',
            actionLabel: 'Reset filters',
            onAction: () {
              _searchController.clear();
              setState(() {
                _query = '';
                _streamFilter = 'All';
              });
            },
          )
        else
          ResponsiveGrid(
            itemExtent: 288,
            maxColumns: 2,
            children: [
              for (final company in companies)
                _CompanyCard(
                  company: company,
                  onViewPlacements: widget.onViewPlacements,
                ),
            ],
          ),
      ],
    );
  }
}

class _CompanyCard extends StatelessWidget {
  const _CompanyCard({
    required this.company,
    required this.onViewPlacements,
  });

  final Company company;
  final VoidCallback onViewPlacements;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                ),
                alignment: Alignment.center,
                child: Text(
                  company.initial,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: scheme.onPrimaryContainer,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      company.name,
                      style: theme.textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(company.sector, style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
              StatusBadge(
                label: company.isHiring ? 'Hiring' : 'Watchlist',
                tone: company.tone,
                compact: true,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            company.description,
            style: theme.textTheme.bodySmall,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              for (final stream in company.hiringStreams.take(3))
                StatusBadge(label: stream, tone: StatusTone.neutral, compact: true),
            ],
          ),
          const Spacer(),
          const Divider(height: 1),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    const Icon(AppIcons.location, size: 14),
                    const SizedBox(width: AppSpacing.xs),
                    Expanded(
                      child: Text(
                        company.locations.join(' · '),
                        style: theme.textTheme.bodySmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton.icon(
                onPressed: onViewPlacements,
                icon: const Icon(AppIcons.arrowForward, size: 16),
                label: Text('${company.openRoles} open'),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
                  minimumSize: const Size(0, 32),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
