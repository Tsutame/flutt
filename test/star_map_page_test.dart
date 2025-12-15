import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:astronomy_app/pages/star_map_page.dart';

void main() {
  testWidgets('StarMapPage renders and has zoom controls', (
    WidgetTester tester,
  ) async {
    // Wrap in MaterialApp to provide Theme and other ancestors
    await tester.pumpWidget(const MaterialApp(home: StarMapPage()));

    // Verify AppBar title
    expect(find.text('Star Map'), findsOneWidget);

    // Verify Zoom In button (Add icon)
    expect(find.byIcon(Icons.add), findsOneWidget);

    // Verify Zoom Out button (Remove icon)
    expect(find.byIcon(Icons.remove), findsOneWidget);

    // Verify Reset button (Restart Alt icon)
    expect(find.byIcon(Icons.restart_alt), findsOneWidget);

    // Wait for the deferred loading to complete
    await tester.pump(const Duration(milliseconds: 500));

    // Verify SvgPicture is present (by type won't work easily if implementation specifics,
    // but we can look for the InteractiveViewer)
    expect(find.byType(InteractiveViewer), findsOneWidget);
  });
}
