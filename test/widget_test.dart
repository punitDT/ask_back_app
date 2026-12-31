// This is a basic Flutter widget test.
import 'package:flutter_test/flutter_test.dart';
import 'package:ask_back_app/app.dart';

void main() {
  testWidgets('Widget smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const AskBackApp());
    expect(find.byType(AskBackApp), findsOneWidget);
  });
}
