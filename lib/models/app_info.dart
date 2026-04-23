import 'package:flutter/material.dart';

class AppInfo {
  final String packageName;
  final String appName;
  final Uint8ListWrapper? icon;

  const AppInfo({
    required this.packageName,
    required this.appName,
    this.icon,
  });
}

class Uint8ListWrapper {
  final List<int> bytes;
  const Uint8ListWrapper(this.bytes);
}
