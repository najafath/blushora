import 'package:flutter_test/flutter_test.dart';
import 'package:blushora/main.dart';

void main() {
  testWidgets('Blushora app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const BlushoraApp());

    expect(find.text('BLUSHORA'), findsOneWidget);
  });
}