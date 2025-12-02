// This is a basic Flutter widget test.

import 'package:flutter_test/flutter_test.dart';
import 'package:sheet_music_viewer/main.dart';

void main() {
  testWidgets('App shows a hello world message', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the hello world message is displayed.
    expect(find.text('Hello, World!'), findsOneWidget);
  });
}
