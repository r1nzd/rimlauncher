import 'package:flutter/services.dart';

class PermissionsBridge {
  static const MethodChannel _channel = MethodChannel('rimlauncher/permissions');

  Future<bool> isOverlayGranted() async =>
      await _channel.invokeMethod<bool>('isOverlayGranted') ?? false;

  Future<bool> isAccessibilityGranted() async =>
      await _channel.invokeMethod<bool>('isAccessibilityGranted') ?? false;

  Future<bool> isBatteryUnrestricted() async =>
      await _channel.invokeMethod<bool>('isBatteryUnrestricted') ?? false;

  Future<void> openOverlaySettings() =>
      _channel.invokeMethod<void>('openOverlaySettings');

  Future<void> openAccessibilitySettings() =>
      _channel.invokeMethod<void>('openAccessibilitySettings');

  Future<void> openBatterySettings() =>
      _channel.invokeMethod<void>('openBatterySettings');
}
