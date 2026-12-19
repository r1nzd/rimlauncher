import 'package:flutter/material.dart';

import 'core_bridge.dart';

void main() {
  runApp(MLauncherApp(coreVersion: CoreBridge.open().version));
}

class MLauncherApp extends StatelessWidget {
  const MLauncherApp({super.key, required this.coreVersion});

  final int coreVersion;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'mlauncher',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
      ),
      home: Scaffold(
        body: Center(child: Text('mlauncher core v$coreVersion')),
      ),
    );
  }
}
