import 'package:flutter_test/flutter_test.dart';
import 'package:mlauncher/main.dart';

void main() {
  testWidgets('shows app name', (WidgetTester tester) async {
    await tester.pumpWidget(const MLauncherApp());
    expect(find.text('mlauncher'), findsOneWidget);
  });
}
