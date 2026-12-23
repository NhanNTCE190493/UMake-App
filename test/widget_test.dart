import 'package:flutter_test/flutter_test.dart';
import 'package:umake_app/main.dart';

void main() {
  testWidgets('UMake app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const UMakeApp());

    // Verify that UMake wordmark is rendered
    expect(find.text('UMake'), findsOneWidget);
  });
}
