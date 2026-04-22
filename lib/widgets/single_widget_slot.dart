import 'package:flutter/material.dart';
import '../theme/theme.dart';
import '../theme/colors.dart';

/// Placeholder slot for a single widget (Tasks / Calendar / Timer).
/// In a real launcher this would be replaced by an AppWidgetHost.
class SingleWidgetSlot extends StatelessWidget {
  const SingleWidgetSlot({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(NirvanaSpacing.block),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(NirvanaSpacing.radius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'ווידג׳ט',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: NirvanaColors.accent,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: NirvanaSpacing.unit),
          Text(
            'בחרי ווידג׳ט בהגדרות',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }
}
