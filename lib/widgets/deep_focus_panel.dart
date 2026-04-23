import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/launcher_provider.dart';
import '../theme/app_theme.dart';

class DeepFocusPanel extends StatelessWidget {
  const DeepFocusPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LauncherProvider>();
    final isDeepFocus = provider.mode == LauncherMode.deepFocus;

    if (!isDeepFocus) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: provider.focusTimerActive
          ? _ActiveTimer()
          : _TimerPicker(),
    );
  }
}

class _TimerPicker extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = context.read<LauncherProvider>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'בחרי משך Deep Focus',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
          textDirection: TextDirection.rtl,
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [15, 25, 45, 60].map((min) {
            return GestureDetector(
              onTap: () => provider.startFocusTimer(min),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '$min דק׳',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _ActiveTimer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LauncherProvider>();
    final minutes = provider.focusMinutesRemaining;

    return Row(
      textDirection: TextDirection.rtl,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.15),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '$minutes',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            'דקות נותרו במצב Deep Focus',
            style: Theme.of(context).textTheme.bodyMedium,
            textDirection: TextDirection.rtl,
          ),
        ),
        GestureDetector(
          onTap: () => provider.setMode(LauncherMode.calm),
          child: Icon(
            Icons.close,
            size: 18,
            color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.5),
          ),
        ),
      ],
    );
  }
}
