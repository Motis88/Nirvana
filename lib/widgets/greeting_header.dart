import 'package:flutter/material.dart';

/// Displays a time-sensitive greeting: "בוקר טוב", "אחר הצהריים שקט", etc.
class GreetingHeader extends StatelessWidget {
  const GreetingHeader({super.key});

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'בוקר טוב ☀️';
    if (hour < 17) return 'מה חשוב עכשיו?';
    if (hour < 21) return 'ערב שקט 🌙';
    return 'מנוחה טובה 🌿';
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _greeting(),
      style: Theme.of(context).textTheme.headlineMedium,
    );
  }
}
