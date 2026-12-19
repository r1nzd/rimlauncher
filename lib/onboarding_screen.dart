import 'package:flutter/material.dart';

import 'permissions_bridge.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.bridge});

  final PermissionsBridge bridge;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with WidgetsBindingObserver {
  bool _overlay = false;
  bool _accessibility = false;
  bool _battery = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refresh();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refresh();
    }
  }

  Future<void> _refresh() async {
    final overlay = await widget.bridge.isOverlayGranted();
    final accessibility = await widget.bridge.isAccessibilityGranted();
    final battery = await widget.bridge.isBatteryUnrestricted();
    if (!mounted) return;
    setState(() {
      _overlay = overlay;
      _accessibility = accessibility;
      _battery = battery;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Set up rimlauncher')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _StepCard(
            index: 1,
            title: 'Display over other apps',
            granted: _overlay,
            enabled: true,
            onPressed: widget.bridge.openOverlaySettings,
          ),
          _StepCard(
            index: 2,
            title: 'Accessibility service',
            granted: _accessibility,
            enabled: _overlay,
            onPressed: widget.bridge.openAccessibilitySettings,
          ),
          _StepCard(
            index: 3,
            title: 'Autostart and battery',
            granted: _battery,
            enabled: _overlay && _accessibility,
            onPressed: widget.bridge.openBatterySettings,
          ),
        ],
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  const _StepCard({
    required this.index,
    required this.title,
    required this.granted,
    required this.enabled,
    required this.onPressed,
  });

  final int index;
  final String title;
  final bool granted;
  final bool enabled;
  final Future<void> Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(child: Text('$index')),
        title: Text(title),
        subtitle: Text(granted ? 'Granted' : 'Not granted'),
        trailing: granted
            ? const Icon(Icons.check_circle)
            : FilledButton(
                onPressed: enabled ? onPressed : null,
                child: const Text('Open'),
              ),
      ),
    );
  }
}
