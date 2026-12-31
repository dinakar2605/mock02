import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:rainwater_calculator/app.dart';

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
      expect(find.text(label), findsOneWidget);
    }
    expect(find.text('Upcoming placement drives'), findsOneWidget);
  });

  testWidgets('Navigation switches between Companies and Settings', (tester) async {
    await tester.pumpWidget(const CampusPlaceApp());

    await tester.tap(find.text('Companies'));
    await tester.pumpAndSettle();
    expect(find.text('Companies hiring on campus'), findsOneWidget);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Theme mode'), findsOneWidget);
  });
}
