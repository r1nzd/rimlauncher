import 'package:flutter/material.dart';

import 'core_bridge.dart';
import 'onboarding_screen.dart';
import 'permissions_bridge.dart';

void main() {
  runApp(
    RimLauncherApp(
      coreVersion: CoreBridge.open().version,
      bridge: PermissionsBridge(),
    ),
  );
}

class RimLauncherApp extends StatelessWidget {
  const RimLauncherApp({
    super.key,
    required this.coreVersion,
    required this.bridge,
  });

  final int coreVersion;
  final PermissionsBridge bridge;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'rimlauncher core v$coreVersion',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
      ),
      home: OnboardingScreen(bridge: bridge),
    );
  }
}
