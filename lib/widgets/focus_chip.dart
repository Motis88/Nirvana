import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/launcher_provider.dart';
import '../theme/app_theme.dart';

class FocusChip extends StatelessWidget {
  const FocusChip({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LauncherProvider>();
    final mode = provider.mode;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: LauncherMode.values
          .map((m) => _ModeChip(mode: m, isSelected: mode == m))
          .toList(),
    );
  }
}

class _ModeChip extends StatelessWidget {
  final LauncherMode mode;
  final bool isSelected;

  const _ModeChip({required this.mode, required this.isSelected});

  String get label {
    switch (mode) {
      case LauncherMode.calm:
        return 'Calm';
      case LauncherMode.deepFocus:
        return 'Deep Focus';
      case LauncherMode.weekend:
        return 'Weekend';
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<LauncherProvider>();
    final color = isSelected
        ? Theme.of(context).colorScheme.primary
        : Theme.of(context).colorScheme.surface;
    final textColor = isSelected
        ? Colors.white
        : Theme.of(context).textTheme.bodyMedium?.color;

    return GestureDetector(
      onTap: () => provider.setMode(mode),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: textColor,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
        ),
      ),
    );
  }
}
