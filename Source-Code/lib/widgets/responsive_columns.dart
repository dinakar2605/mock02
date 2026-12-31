import 'package:material_ui/material_ui.dart';

import '../core/app_spacing.dart';

/// Places primary content and a supporting sidebar side by side on wide
/// screens, and stacks them vertically on compact screens.
class ResponsiveColumns extends StatelessWidget {
  const ResponsiveColumns({
    super.key,
    required this.primary,
    required this.sidebar,
  });

  final Widget primary;
  final Widget sidebar;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= AppSpacing.expandedBreakpoint) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 3, child: primary),
              const SizedBox(width: AppSpacing.xl),
              SizedBox(width: 340, child: sidebar),
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            primary,
            const SizedBox(height: AppSpacing.xxl),
            sidebar,
          ],
        );
      },
    );
  }
}
