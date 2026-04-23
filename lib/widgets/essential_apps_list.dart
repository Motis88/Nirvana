import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/launcher_provider.dart';
import '../services/apps_service.dart';
import '../theme/app_theme.dart';
import 'app_icon_widget.dart';

class EssentialAppsList extends StatelessWidget {
  const EssentialAppsList({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LauncherProvider>();
    final pinned = provider.pinnedApps;

    if (pinned.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Text(
          'לחצי לחיצה ארוכה על אפליקציה במגירה כדי לנעוץ אותה כאן',
          style: Theme.of(context).textTheme.bodyMedium,
          textAlign: TextAlign.center,
          textDirection: TextDirection.rtl,
        ),
      );
    }

    return Column(
      children: pinned
          .map((app) => _AppRow(app: app))
          .toList(),
    );
  }
}

class _AppRow extends StatelessWidget {
  final AppData app;

  const _AppRow({required this.app});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<LauncherProvider>();

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => provider.launchApp(app.packageName),
      onLongPress: () => _showOptions(context, provider),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        child: Row(
          textDirection: TextDirection.rtl,
          children: [
            AppIconWidget(iconBytes: app.icon),
            const SizedBox(width: 16),
            Text(
              app.appName,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }

  void _showOptions(BuildContext context, LauncherProvider provider) {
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
            ListTile(
              title: Text(
                'הסר מהמסך הבית',
                style: Theme.of(context).textTheme.bodyLarge,
                textDirection: TextDirection.rtl,
              ),
              leading: const Icon(Icons.push_pin_outlined),
              onTap: () {
                provider.unpinApp(app.packageName);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
