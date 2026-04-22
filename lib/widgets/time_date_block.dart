import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Shows the current time (large) and date (secondary) — updates every minute.
class TimeDateBlock extends StatefulWidget {
  const TimeDateBlock({super.key});

  @override
  State<TimeDateBlock> createState() => _TimeDateBlockState();
}

class _TimeDateBlockState extends State<TimeDateBlock> {
  late DateTime _now;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _now = DateTime.now();
    // Align to the next minute boundary so the clock ticks precisely.
    final secondsUntilNextMinute = 60 - _now.second;
    Future.delayed(Duration(seconds: secondsUntilNextMinute), () {
      if (!mounted) return;
      setState(() => _now = DateTime.now());
      _timer = Timer.periodic(const Duration(minutes: 1), (_) {
        if (mounted) setState(() => _now = DateTime.now());
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final timeStr = DateFormat('HH:mm').format(_now);
    final dateStr = DateFormat('EEEE, d בMMMM', 'he').format(_now);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(timeStr, style: Theme.of(context).textTheme.displayLarge),
        const SizedBox(height: 4),
        Text(dateStr, style: Theme.of(context).textTheme.bodyLarge),
      ],
    );
  }
}
