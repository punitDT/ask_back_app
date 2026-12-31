// This is a basic Flutter widget test.

import 'package:flutter_test/flutter_test.dart';
import 'package:ask_back_app/main.dart';

void main() {
  testWidgets('Widget smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const AskBackApp());

    // Verify that the app is properly loaded.
    expect(find.byType(AskBackApp), findsOneWidget);
  });
}