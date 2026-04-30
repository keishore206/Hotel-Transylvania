import 'package:flutter_test/flutter_test.dart';
import 'package:urban_feast/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const UrbanFeastApp());
    expect(find.text('Urban Feast'), findsOneWidget);
  });
}
