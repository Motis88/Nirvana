import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'models/nirvana_settings.dart';
import 'providers/settings_provider.dart';
import 'screens/home_screen.dart';
import 'theme/theme.dart';

/// Root widget — picks the right [ThemeData] from [SettingsProvider].
class NirvanaApp extends StatelessWidget {
  const NirvanaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>().settings;

    // Hide status bar for a true full-screen launcher feel.
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

    final themeData = switch (settings.theme) {
      ThemeVariant.dark => NirvanaTheme.dark(),
      _ => NirvanaTheme.light(), // warm and light both use the light base
    };

    return MediaQuery(
      // Apply user-chosen text scale factor.
      data: MediaQueryData.fromView(View.of(context)).copyWith(
        textScaler: TextScaler.linear(settings.textSize.scale),
      ),
      child: MaterialApp(
        title: 'Nirvana',
        debugShowCheckedModeBanner: false,
        theme: themeData,
        home: const HomeScreen(),
      ),
    );
  }
}
