import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_item.dart';
import '../providers/apps_provider.dart';
import '../providers/settings_provider.dart';
import '../theme/theme.dart';
import '../theme/colors.dart';

/// A single tappable row representing one installed app.
/// Long-press opens a context menu to toggle essential / hidden state.
class AppIconTile extends StatelessWidget {
  final AppItem app;
  final bool showDivider;

  const AppIconTile({super.key, required this.app, this.showDivider = true});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>().settings;

    return GestureDetector(
      onTap: () => context.read<AppsProvider>().launch(app.packageName),
      onLongPress: () => _showMenu(context),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: NirvanaSpacing.unit,
              horizontal: NirvanaSpacing.unit * 2,
            ),
            child: Row(
              children: [
                // Icon (monochrome optional) or text-only
                if (!settings.showMonochromeIcons && app.icon != null)
                  _AppIcon(bytes: app.icon!)
                else
                  _PlaceholderIcon(name: app.appName),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    app.appName,
                    style: Theme.of(context).textTheme.titleMedium,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          if (showDivider)
            Divider(
              indent: NirvanaSpacing.unit * 2 + 40 + 16,
              endIndent: NirvanaSpacing.unit * 2,
            ),
        ],
      ),
    );
  }

  void _showMenu(BuildContext context) {
    final appsProvider = context.read<AppsProvider>();
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(NirvanaSpacing.radius),
        ),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(NirvanaSpacing.block),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.push_pin_outlined),
              title: Text(
                app.isEssential ? 'הסר מרשימה חיונית' : 'הוסף לרשימה חיונית',
              ),
              onTap: () {
                appsProvider.toggleEssential(app.packageName);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.visibility_off_outlined),
              title: Text(app.isHidden ? 'הצג אפליקציה' : 'הסתר אפליקציה'),
              onTap: () {
                appsProvider.toggleHidden(app.packageName);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _AppIcon extends StatelessWidget {
  final Uint8List bytes;
  const _AppIcon({required this.bytes});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 40,
      height: 40,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.memory(bytes, fit: BoxFit.contain),
      ),
    );
  }
}

class _PlaceholderIcon extends StatelessWidget {
  final String name;
  const _PlaceholderIcon({required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: NirvanaColors.accent.withAlpha(30),
        borderRadius: BorderRadius.circular(8),
      ),
      alignment: Alignment.center,
      child: Text(
        name.isNotEmpty ? name[0].toUpperCase() : '?',
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: NirvanaColors.accent,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
