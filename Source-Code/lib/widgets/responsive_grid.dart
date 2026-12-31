import 'package:material_ui/material_ui.dart';

import '../core/app_spacing.dart';

/// Responsive, non-scrolling grid used inside page scroll views.
class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    super.key,
    required this.children,
    this.spacing = AppSpacing.md,
    this.maxColumns = 3,
    this.itemExtent = 260,
  });

  final List<Widget> children;
  final double spacing;
  final int maxColumns;
  final double itemExtent;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = AppSpacing.gridColumns(
          constraints.maxWidth,
          max: maxColumns,
        );
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: spacing,
            mainAxisSpacing: spacing,
            mainAxisExtent: itemExtent,
          ),
          itemCount: children.length,
          itemBuilder: (context, index) => children[index],
        );
      },
    );
  }
}
