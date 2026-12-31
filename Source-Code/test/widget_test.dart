import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:rainwater_calculator/app.dart';
import 'package:rainwater_calculator/widgets/opportunity_card.dart';

void main() {
  testWidgets('CampusPlace shell renders all seven destinations', (tester) async {
    await tester.pumpWidget(const CampusPlaceApp());

    expect(find.text('CampusPlace'), findsOneWidget);
    for (final label in [
      'Home',
      'Companies',
      'Placements',
      'Applications',
      'Prep',
      'Profile',
      'Settings',
    ]) {
      expect(
        find.descendant(of: find.byType(NavigationRail), matching: find.text(label)),
        findsOneWidget,
      );
    }
    expect(find.text('Upcoming placement drives'), findsOneWidget);
  });

  testWidgets('Compact navigation switches destinations and app-bar actions', (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(const CampusPlaceApp());

    await tester.tap(find.descendant(
      of: find.byType(NavigationBar),
      matching: find.text('Companies'),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Companies hiring on campus'), findsOneWidget);

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Theme mode'), findsOneWidget);

    await tester.tap(find.byTooltip('Student profile'));
    await tester.pumpAndSettle();
    expect(find.text('Academic details'), findsOneWidget);
  });

  testWidgets('Placement cards show drive fields and open details', (tester) async {
    await tester.pumpWidget(const CampusPlaceApp());

    final card = find.byWidgetPredicate(
      (widget) => widget is OpportunityCard && widget.drive.id == 'd1',
    ).first;
    expect(card, findsOneWidget);

    expect(
      find.descendant(of: card, matching: find.text('Northstar Digital')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: card, matching: find.text('Associate Software Engineer')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: card, matching: find.text('₹6.5 LPA')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: card, matching: find.text('Bengaluru · Hybrid')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: card, matching: find.textContaining('Eligibility:')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: card, matching: find.textContaining('Apply by')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: card, matching: find.text('View drive details')),
      findsOneWidget,
    );

    await tester.ensureVisible(card);
    await tester.pumpAndSettle();
    await tester.tap(card);
    await tester.pumpAndSettle();

    final sheet = find.byType(BottomSheet);
    expect(sheet, findsOneWidget);
    expect(
      find.descendant(of: sheet, matching: find.text('About this drive')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: sheet, matching: find.text('Eligibility criteria')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: sheet, matching: find.text('Salary / Stipend')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: sheet, matching: find.text('Full eligibility check')),
      findsOneWidget,
    );
  });
}
