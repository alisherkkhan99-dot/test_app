import 'package:flutter_test/flutter_test.dart';
import 'package:test_app/app.dart';

void main() {
  testWidgets('App renders', (WidgetTester tester) async {
    await tester.pumpWidget(const App());
  });
}
