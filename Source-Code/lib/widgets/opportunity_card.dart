import 'package:flutter/material.dart';

import '../core/app_icons.dart';
import '../core/app_spacing.dart';
import '../models/placement_drive.dart';
import '../theme/app_colors.dart';
import 'app_card.dart';
import 'status_badge.dart';

class OpportunityCard extends StatelessWidget {
  const OpportunityCard({
    super.key,
    required this.drive,
    required this.eligible,
    this.onTap,
    this.onBookmark,
    this.bookmarked = false,
    this.compact = false,
  });

  final PlacementDrive drive;
  final bool eligible;
  final VoidCallback? onTap;
  final VoidCallback? onBookmark;
  final bool bookmarked;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                ),
                alignment: Alignment.center,
                child: Text(
                  drive.company.substring(0, 1).toUpperCase(),
                  style: theme.textTheme.titleLarge?.copyWith(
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
                    Text(drive.company, style: theme.textTheme.labelLarge),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(drive.role, style: theme.textTheme.titleMedium),
                  ],
                ),
              ),
              if (onBookmark != null)
                IconButton(
                  onPressed: onBookmark,
                  tooltip: bookmarked ? 'Remove bookmark' : 'Save drive',
                  icon: Icon(
                    bookmarked ? AppIcons.bookmarked : AppIcons.bookmark,
                    color: bookmarked ? scheme.primary : scheme.onSurfaceVariant,
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              StatusBadge(
                label: drive.typeLabel,
                tone: StatusTone.info,
                compact: true,
              ),
              StatusBadge(
                label: eligible ? 'Eligible' : 'Check criteria',
                tone: eligible ? StatusTone.success : StatusTone.warning,
                icon: eligible ? AppIcons.check : AppIcons.warning,
                compact: true,
              ),
            ],
          ),
          if (!compact) ...[
            const SizedBox(height: AppSpacing.md),
            Text(
              drive.eligibilitySummary,
              style: theme.textTheme.bodySmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
          const Divider(height: 1),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: _MetaItem(
                  icon: AppIcons.location,
                  label: drive.location,
                ),
              ),
              Expanded(
                child: _MetaItem(
                  icon: AppIcons.package,
                  label: drive.compensation,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              Expanded(
                child: _MetaItem(
                  icon: AppIcons.schedule,
                  label: drive.deadlineLabel,
                ),
              ),
              Icon(
                AppIcons.chevronRight,
                size: 18,
                color: scheme.onSurfaceVariant,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetaItem extends StatelessWidget {
  const _MetaItem({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Icon(icon, size: 15, color: scheme.onSurfaceVariant),
        const SizedBox(width: AppSpacing.xs),
        Expanded(
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
