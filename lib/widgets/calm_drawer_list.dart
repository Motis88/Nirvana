import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/apps_provider.dart';
import '../widgets/app_icon_tile.dart';
import '../widgets/quick_search_bar.dart';
import '../theme/theme.dart';

/// Scrollable alphabetical list of all (visible) installed apps.
/// Used in the App Drawer screen.
class CalmDrawerList extends StatelessWidget {
  const CalmDrawerList({super.key});

  @override
  Widget build(BuildContext context) {
    final apps = context.watch<AppsProvider>().visibleApps;
    final loading = context.watch<AppsProvider>().loading;

    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(
            NirvanaSpacing.block,
            NirvanaSpacing.block,
            NirvanaSpacing.block,
            NirvanaSpacing.unit,
          ),
          child: QuickSearchBar(),
        ),
        Expanded(
          child: loading
              ? const Center(child: CircularProgressIndicator())
              : ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: apps.length,
                  itemBuilder: (_, i) => AppIconTile(app: apps[i]),
                ),
        ),
      ],
    );
  }
}
