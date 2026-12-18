import 'package:flutter/material.dart';

void main() {
  runApp(const MLauncherApp());
}

class MLauncherApp extends StatelessWidget {
  const MLauncherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'mlauncher',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
      ),
      home: const Scaffold(
        body: Center(child: Text('mlauncher')),
      ),
    );
  }
}
