import 'package:flutter/material.dart';
import '../widgets/calm_drawer_list.dart';
import '../theme/theme.dart';
import 'settings_screen.dart';

/// Full-screen alphabetical app drawer.
/// Slide down / tap the handle to close.
class DrawerScreen extends StatelessWidget {
  const DrawerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Drag handle + settings button
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: NirvanaSpacing.block,
                vertical: NirvanaSpacing.unit,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.keyboard_arrow_down),
                    tooltip: 'סגור',
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  Text(
                    'כל האפליקציות',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  IconButton(
                    icon: const Icon(Icons.settings_outlined),
                    tooltip: 'הגדרות',
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const SettingsScreen(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Expanded(child: CalmDrawerList()),
          ],
        ),
      ),
    );
  }
}
