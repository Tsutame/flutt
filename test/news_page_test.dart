import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:astronomy_app/pages/news_page.dart';

void main() {
  testWidgets('NewsPage renders articles and tap interaction', (
    WidgetTester tester,
  ) async {
    // Wrap in MaterialApp to provide Theme and other ancestors
    await tester.pumpWidget(const MaterialApp(home: NewsPage()));

    // Verify AppBar title
    expect(find.text('Astronomy News'), findsOneWidget);

    // Verify at least one article title is present (from dummy data)
    expect(
      find.text('James Webb Telescope Discovers New Galaxy'),
      findsOneWidget,
    );

    // Verify "Read More" text is present (indicator of the new UI)
    expect(find.text('Read More'), findsAtLeastNWidgets(1));

    // Tap on the first "Read More"
    // Note: We cannot easily verify URL launch without mocking,
    // but we can ensure the tap handler doesn't crash.
    await tester.tap(find.text('Read More').first);
    await tester.pumpAndSettle();
  });
}
