import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/launcher_provider.dart';
import '../theme/app_theme.dart';

class GentleNudgeCard extends StatelessWidget {
  const GentleNudgeCard({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LauncherProvider>();
    if (!provider.showNudge) return const SizedBox.shrink();

    return AnimatedOpacity(
      opacity: 1.0,
      duration: const Duration(milliseconds: 300),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'כל הכבוד, סיימת את הפוקוס 🌿',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(height: 6),
            Text(
              'רוצה להמשיך עוד קצת, או לקחת הפסקה?',
              style: Theme.of(context).textTheme.bodyMedium,
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _NudgeButton(
                  label: 'הפסקה',
                  onTap: () => provider.dismissNudge(),
                  isPrimary: false,
                ),
                const SizedBox(width: 8),
                _NudgeButton(
                  label: 'עוד 15 דק׳',
                  onTap: () => provider.extendFocus(15),
                  isPrimary: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _NudgeButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool isPrimary;

  const _NudgeButton({
    required this.label,
    required this.onTap,
    required this.isPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isPrimary
              ? Theme.of(context).colorScheme.primary
              : Colors.transparent,
          border: isPrimary
              ? null
              : Border.all(
                  color: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.color
                          ?.withOpacity(0.3) ??
                      Colors.grey,
                ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: isPrimary
                    ? Colors.white
                    : Theme.of(context).textTheme.bodyMedium?.color,
                fontWeight: FontWeight.w600,
              ),
        ),
      ),
    );
  }
}
