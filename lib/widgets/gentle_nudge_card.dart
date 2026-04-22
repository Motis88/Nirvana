import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/theme.dart';

/// A gentle, non-judgmental nudge card shown after screen-time thresholds.
class GentleNudgeCard extends StatefulWidget {
  final String message;
  const GentleNudgeCard({super.key, required this.message});

  @override
  State<GentleNudgeCard> createState() => _GentleNudgeCardState();
}

class _GentleNudgeCardState extends State<GentleNudgeCard> {
  bool _dismissed = false;

  @override
  Widget build(BuildContext context) {
    if (_dismissed) return const SizedBox.shrink();

    return AnimatedOpacity(
      opacity: 1,
      duration: const Duration(milliseconds: 200),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: NirvanaSpacing.block),
        padding: const EdgeInsets.all(NirvanaSpacing.block),
        decoration: BoxDecoration(
          color: NirvanaColors.sage.withAlpha(60),
          borderRadius: BorderRadius.circular(NirvanaSpacing.radius),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                widget.message,
                style: Theme.of(context).textTheme.bodySmall,
                textDirection: TextDirection.rtl,
              ),
            ),
            const SizedBox(width: NirvanaSpacing.unit),
            GestureDetector(
              onTap: () => setState(() => _dismissed = true),
              child: Icon(
                Icons.close,
                size: 16,
                color: NirvanaColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
