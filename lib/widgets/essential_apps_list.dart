import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/apps_provider.dart';
import '../models/app_item.dart';
import '../theme/theme.dart';
import 'app_icon_tile.dart';

/// Displays the pinned 4–6 essential apps on the home screen.
class EssentialAppsList extends StatelessWidget {
  const EssentialAppsList({super.key});

  @override
  Widget build(BuildContext context) {
    final apps = context.watch<AppsProvider>().essentialApps;

    if (apps.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: NirvanaSpacing.block),
        child: Text(
          'לחץ לחיצה ארוכה על אפליקציה כדי להוסיפה לרשימת החיוניים',
          style: Theme.of(context).textTheme.bodySmall,
          textAlign: TextAlign.center,
        ),
      );
    }

    return Column(
      children: apps
          .take(6)
          .map((app) => AppIconTile(app: app))
          .toList(),
    );
  }
}
