import 'package:flutter_test/flutter_test.dart';
import 'package:rimlauncher/main.dart';
import 'package:rimlauncher/permissions_bridge.dart';

class FakeBridge extends PermissionsBridge {
  @override
  Future<bool> isOverlayGranted() async => true;

  @override
  Future<bool> isAccessibilityGranted() async => false;

  @override
  Future<bool> isBatteryUnrestricted() async => false;
}

void main() {
  testWidgets('shows three onboarding steps', (WidgetTester tester) async {
    await tester.pumpWidget(RimLauncherApp(coreVersion: 1, bridge: FakeBridge()));
    await tester.pumpAndSettle();
    expect(find.text('Display over other apps'), findsOneWidget);
    expect(find.text('Accessibility service'), findsOneWidget);
    expect(find.text('Autostart and battery'), findsOneWidget);
    expect(find.text('Granted'), findsOneWidget);
  });
}
