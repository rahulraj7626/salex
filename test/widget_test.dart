import 'package:flutter_test/flutter_test.dart';
import 'package:salex/main.dart';

void main() {
  testWidgets('App renders successfully and displays title', (
    WidgetTester tester,
  ) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());
    await tester.pump();

    // Verify that the title is rendered.
    expect(find.text('Salex Listings Hub'), findsOneWidget);
  });
}
