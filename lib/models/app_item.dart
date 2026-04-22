import 'dart:typed_data';

/// Represents a single installed application on the device.
class AppItem {
  final String packageName;
  final String appName;
  final Uint8List? icon; // raw PNG bytes from device_apps
  final bool isEssential;
  final bool isHidden;

  const AppItem({
    required this.packageName,
    required this.appName,
    this.icon,
    this.isEssential = false,
    this.isHidden = false,
  });

  AppItem copyWith({
    bool? isEssential,
    bool? isHidden,
  }) {
    return AppItem(
      packageName: packageName,
      appName: appName,
      icon: icon,
      isEssential: isEssential ?? this.isEssential,
      isHidden: isHidden ?? this.isHidden,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is AppItem && other.packageName == packageName;

  @override
  int get hashCode => packageName.hashCode;
}
