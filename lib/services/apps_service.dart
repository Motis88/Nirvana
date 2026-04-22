import 'package:device_apps/device_apps.dart';
import '../models/app_item.dart';

/// Wraps [device_apps] to provide [AppItem] lists.
class AppsService {
  /// Returns all user-installed (non-system) apps sorted alphabetically.
  Future<List<AppItem>> loadInstalledApps() async {
    final apps = await DeviceApps.getInstalledApplications(
      includeAppIcons: true,
      includeSystemApps: false,
      onlyAppsWithLaunchIntent: true,
    );

    final items = apps
        .whereType<ApplicationWithIcon>()
        .map(
          (a) => AppItem(
            packageName: a.packageName,
            appName: a.appName,
            icon: a.icon,
          ),
        )
        .toList();

    items.sort((a, b) => a.appName.compareTo(b.appName));
    return items;
  }

  /// Launches an app by package name.
  Future<bool> launch(String packageName) =>
      DeviceApps.openApp(packageName);
}
