import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:rainwater_calculator/app.dart';
import 'package:rainwater_calculator/screens/applications_tracking_screen.dart';
import 'package:rainwater_calculator/screens/interview_schedules_screen.dart';
import 'package:rainwater_calculator/screens/preparation_resources_screen.dart';
import 'package:rainwater_calculator/screens/recruitment_rounds_screen.dart';
import 'package:rainwater_calculator/screens/saved_opportunities_screen.dart';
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

  testWidgets('Application workspaces switch across tracking rounds interviews and saved', (tester) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(const CampusPlaceApp());

    await tester.tap(find.descendant(
      of: find.byType(NavigationRail),
      matching: find.text('Applications'),
    ));
    await tester.pumpAndSettle();

    expect(find.byType(ApplicationsTrackingScreen), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(ApplicationsTrackingScreen),
        matching: find.text('Application tracking'),
      ),
      findsOneWidget,
    );

    await tester.tap(find.widgetWithText(FilterChip, 'Rounds'));
    await tester.pumpAndSettle();
    expect(find.byType(RecruitmentRoundsScreen), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(RecruitmentRoundsScreen),
        matching: find.textContaining('rounds completed'),
      ),
      findsOneWidget,
    );

    await tester.tap(find.widgetWithText(FilterChip, 'Interviews'));
    await tester.pumpAndSettle();
    expect(find.byType(InterviewSchedulesScreen), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(InterviewSchedulesScreen),
        matching: find.text('Interview day checklist'),
      ),
      findsOneWidget,
    );

    await tester.tap(find.widgetWithText(FilterChip, 'Phone'));
    await tester.pumpAndSettle();
    expect(find.text('No interviews in this view'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Reset filters'));
    await tester.pumpAndSettle();
    expect(find.text('No interviews in this view'), findsNothing);

    await tester.tap(find.widgetWithText(FilterChip, 'Saved'));
    await tester.pumpAndSettle();
    expect(find.byType(SavedOpportunitiesScreen), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(SavedOpportunitiesScreen),
        matching: find.text('Helix BioLabs'),
      ),
      findsWidgets,
    );

    await tester.tap(find.byTooltip('Remove bookmark').first);
    await tester.pumpAndSettle();
    expect(find.text('No saved opportunities yet'), findsOneWidget);
  });

  testWidgets('Preparation resources show library and interactive checklist', (tester) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(const CampusPlaceApp());

    await tester.tap(find.descendant(
      of: find.byType(NavigationRail),
      matching: find.text('Prep'),
    ));
    await tester.pumpAndSettle();

    final prep = find.byType(PreparationResourcesScreen);
    expect(prep, findsOneWidget);
    expect(
      find.descendant(of: prep, matching: find.text('Study & practice library')),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: prep,
        matching: find.text('One-page UG / PG resume template'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(of: prep, matching: find.text('My preparation checklist')),
      findsOneWidget,
    );

    await tester.tap(find.widgetWithText(FilterChip, 'HR'));
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: prep,
        matching: find.text('Behavioural answer bank'),
      ),
      findsOneWidget,
    );
  });
}
