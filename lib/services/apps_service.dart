import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:android_intent_plus/android_intent.dart';

class AppData {
  final String packageName;
  final String appName;
  final Uint8List? icon;

  const AppData({
    required this.packageName,
    required this.appName,
    this.icon,
  });
}

class AppsService {
  static const _channel = MethodChannel('com.nirvana/apps');

  Future<List<AppData>> getInstalledApps() async {
    final List<dynamic> raw = await _channel.invokeMethod('getInstalledApps');
    return raw.map((item) {
      final map = Map<String, dynamic>.from(item as Map);
      Uint8List? icon;
      final iconRaw = map['icon'];
      if (iconRaw != null) {
        icon = Uint8List.fromList(List<int>.from(iconRaw as List));
      }
      return AppData(
        packageName: map['packageName'] as String,
        appName: map['appName'] as String,
        icon: icon,
      );
    }).toList();
  }

  Future<bool> launchApp(String packageName) async {
    final result = await _channel.invokeMethod<bool>(
      'launchApp',
      {'packageName': packageName},
    );
    return result ?? false;
  }

  Future<void> openSettings() async {
    const intent = AndroidIntent(
      action: 'android.settings.SETTINGS',
    );
    await intent.launch();
  }
}
