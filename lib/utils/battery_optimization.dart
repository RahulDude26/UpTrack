import 'dart:io';

import 'package:permission_handler/permission_handler.dart';
import 'package:android_intent_plus/android_intent.dart';

/// Requests Ignore Battery Optimization permission (Android only)
Future<void> requestIgnoreBatteryOptimizations() async {
  if (!Platform.isAndroid) return;

  final status = await Permission.ignoreBatteryOptimizations.status;

  if (status.isDenied || status.isRestricted) {
    await Permission.ignoreBatteryOptimizations.request();
  }
}

/// Opens Android battery optimization settings so user can manually allow it
void openBatteryOptimizationSettings() {
  if (!Platform.isAndroid) return;

  const intent = AndroidIntent(
    action: 'android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS',
  );

  intent.launch();
}
