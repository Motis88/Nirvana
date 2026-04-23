import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/launcher_provider.dart';
import '../services/apps_service.dart';
import '../theme/app_theme.dart';
import 'app_icon_widget.dart';

class CalmDrawerList extends StatelessWidget {
  const CalmDrawerList({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LauncherProvider>();
    final apps = provider.allApps;

    if (provider.isLoading) {
      return const Center(
        child: CircularProgressIndicator(strokeWidth: 1.5),
      );
    }

    if (apps.isEmpty) {
      return Center(
        child: Text(
          'לא נמצאו אפליקציות',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      );
    }

    return ListView.builder(
      itemCount: apps.length,
      itemExtent: 56,
      itemBuilder: (context, index) {
        final app = apps[index];
        return InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () => provider.launchApp(app.packageName),
          onLongPress: () => _showOptions(context, provider, app.packageName, app.appName),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              textDirection: TextDirection.rtl,
              children: [
                AppIconWidget(iconBytes: app.icon),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    app.appName,
                    style: Theme.of(context).textTheme.bodyLarge,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (provider.isPinned(app.packageName))
                  Icon(
                    Icons.push_pin,
                    size: 14,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                if (provider.isDistracting(app.packageName))
                  Padding(
                    padding: const EdgeInsets.only(right: 4),
                    child: Icon(
                      Icons.do_not_disturb_on_outlined,
                      size: 14,
                      color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.4),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showOptions(
    BuildContext context,
    LauncherProvider provider,
    String packageName,
    String appName,
  ) {
    final isPinned = provider.isPinned(packageName);
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
      ),
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                appName,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: 18,
                    ),
                textDirection: TextDirection.rtl,
              ),
            ),
            ListTile(
              title: Text(
                isPinned ? 'הסר מהמסך הבית' : 'נעץ במסך הבית',
                style: Theme.of(context).textTheme.bodyLarge,
                textDirection: TextDirection.rtl,
              ),
              leading: Icon(
                isPinned ? Icons.push_pin_outlined : Icons.push_pin,
              ),
              onTap: () {
                if (isPinned) {
                  provider.unpinApp(packageName);
                } else {
                  provider.pinApp(packageName);
                }
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text(
                provider.isDistracting(packageName)
                    ? 'הסר מרשימת מסיחות'
                    : 'סמן כמסיח (יוסתר ב-Deep Focus)',
                style: Theme.of(context).textTheme.bodyLarge,
                textDirection: TextDirection.rtl,
              ),
              leading: Icon(
                provider.isDistracting(packageName)
                    ? Icons.do_not_disturb_off_outlined
                    : Icons.do_not_disturb_on_outlined,
              ),
              onTap: () {
                provider.toggleDistracting(packageName);
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text(
                'הסתר אפליקציה',
                style: Theme.of(context).textTheme.bodyLarge,
                textDirection: TextDirection.rtl,
              ),
              leading: const Icon(Icons.visibility_off_outlined),
              onTap: () {
                provider.toggleHide(packageName);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
