import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/launcher_mode.dart';
import '../providers/settings_provider.dart';
import '../theme/colors.dart';
import '../theme/theme.dart';

/// Segmented chip row to switch between Calm / Deep Focus / Weekend.
class FocusChip extends StatelessWidget {
  const FocusChip({super.key});

  @override
  Widget build(BuildContext context) {
    final current = context.watch<SettingsProvider>().settings.mode;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: LauncherMode.values.map((mode) {
        final selected = mode == current;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            curve: Curves.easeOut,
            child: ChoiceChip(
              label: Text(
                mode.labelHe,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: selected ? Colors.white : NirvanaColors.textPrimary,
                    ),
              ),
              selected: selected,
              selectedColor: NirvanaColors.accent,
              backgroundColor: Theme.of(context).colorScheme.surface,
              side: BorderSide.none,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(NirvanaSpacing.radius),
              ),
              onSelected: (_) =>
                  context.read<SettingsProvider>().setMode(mode),
            ),
          ),
        );
      }).toList(),
    );
  }
}
