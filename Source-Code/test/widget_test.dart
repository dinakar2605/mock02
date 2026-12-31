import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:rainwater_calculator/app.dart';

void main() {
  testWidgets('CampusPlace shell renders navigation and dashboard', (tester) async {
    await tester.pumpWidget(const CampusPlaceApp());

    expect(find.text('CampusPlace'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Drives'), findsOneWidget);
    expect(find.text('Applications'), findsOneWidget);
    expect(find.text('Prep'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Upcoming placement drives'), findsOneWidget);
    expect(find.text('Deadlines & schedule'), findsOneWidget);
    expect(find.text('Application status'), findsOneWidget);
    expect(find.text('Interview schedules'), findsOneWidget);
    expect(find.text('Placement updates'), findsOneWidget);
  });

  testWidgets('Navigation switches screens', (tester) async {
    await tester.pumpWidget(const CampusPlaceApp());

    await tester.tap(find.text('Drives').last);
    await tester.pumpAndSettle();

    expect(find.text('Find your next opportunity'), findsOneWidget);
  });
}
