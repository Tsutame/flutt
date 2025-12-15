import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:astronomy_app/main.dart';

void main() {
  testWidgets('Astronomy App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const AstronomyApp());

    // Verify that the home page title is present.
    expect(find.text('Astronomy Hub'), findsOneWidget);

    // Verify that the bottom navigation bar is present.
    expect(find.byType(BottomNavigationBar), findsOneWidget);

    // Verify that we can tap on the Star Map tab.
    await tester.tap(
      find.descendant(
        of: find.byType(BottomNavigationBar),
        matching: find.byIcon(Icons.map),
      ),
    );
    await tester.pumpAndSettle();

    // Verify that the Star Map page is displayed.
    expect(
      find.descendant(of: find.byType(AppBar), matching: find.text('Star Map')),
      findsOneWidget,
    );
  });
}
