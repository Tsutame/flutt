import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:astronomy_app/pages/home_page.dart';

void main() {
  testWidgets('HomePage navigation callbacks work', (
    WidgetTester tester,
  ) async {
    int? navigatedIndex;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: HomePage(
            onNavigate: (index) {
              navigatedIndex = index;
            },
          ),
        ),
      ),
    );

    // Tap Star Map (Index 1)
    await tester.ensureVisible(find.text('Star Map'));
    await tester.tap(find.text('Star Map'));
    await tester.pump();
    expect(navigatedIndex, 1);

    // Tap Planets (Index 2)
    // Note: Planets card might need scrolling if screen is small, but in test environment defaults usually fit or we can scroll
    await tester.ensureVisible(find.text('Planets'));
    await tester.tap(find.text('Planets'));
    await tester.pump();
    expect(navigatedIndex, 2);

    // Tap News (Index 3)
    await tester.ensureVisible(find.text('News'));
    await tester.tap(find.text('News'));
    await tester.pump();
    expect(navigatedIndex, 3);
  });
}
