import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:astronomy_app/pages/planet_info_page.dart';

void main() {
  testWidgets('PlanetInfoPage renders and navigates to detail', (
    WidgetTester tester,
  ) async {
    // Provide a MaterialApp for navigation context
    await tester.pumpWidget(const MaterialApp(home: PlanetInfoPage()));

    // Verify list renders (assuming standard 8 planets or dummy data)
    expect(find.byType(ListView), findsOneWidget);

    // Find the first planet hero image
    final heroFinder = find.byType(Hero).first;
    expect(heroFinder, findsOneWidget);

    // Tap on the first planet to navigate
    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();

    // Verify detail page is pushed
    // "Distance from Sun" is a specific string in the detail page
    expect(find.text('Distance from Sun'), findsOneWidget);

    // Verify Hero transition completed (image should still be present)
    expect(find.byType(Image), findsOneWidget);
  });
}
