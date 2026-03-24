// Basic app test for Circul.Vibe
import 'package:flutter_test/flutter_test.dart';
import 'package:circul_vibe/main.dart';

void main() {
  testWidgets('App starts with splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const CirculVibeApp());
    // App should render without errors
    expect(find.byType(CirculVibeApp), findsOneWidget);
  });
}
