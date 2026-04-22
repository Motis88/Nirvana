import 'package:flutter/material.dart';
import 'colors.dart';
import 'typography.dart';

/// Nirvana Design System — spacing constants.
abstract final class NirvanaSpacing {
  static const double unit = 8.0;       // base grid unit
  static const double block = 24.0;     // spacing between main blocks
  static const double radius = 14.0;    // border radius — subtle, not "bubbly"
}

/// Nirvana Design System — animation constants.
abstract final class NirvanaMotion {
  static const Duration fast = Duration(milliseconds: 120);
  static const Duration normal = Duration(milliseconds: 150);
  static const Curve curve = Curves.easeOut;
}

/// Builds the full [ThemeData] for Nirvana.
abstract final class NirvanaTheme {
  static ThemeData light() => _build(dark: false);
  static ThemeData dark() => _build(dark: true);

  static ThemeData _build({required bool dark}) {
    final Color bg = dark ? NirvanaColors.baseDark : NirvanaColors.base;
    final Color surface = dark ? NirvanaColors.surfaceDark : NirvanaColors.surface;
    final Color text = dark ? NirvanaColors.textPrimaryDark : NirvanaColors.textPrimary;

    return ThemeData(
      useMaterial3: true,
      brightness: dark ? Brightness.dark : Brightness.light,
      scaffoldBackgroundColor: bg,
      colorScheme: ColorScheme(
        brightness: dark ? Brightness.dark : Brightness.light,
        primary: NirvanaColors.accent,
        onPrimary: Colors.white,
        secondary: NirvanaColors.sage,
        onSecondary: NirvanaColors.textPrimary,
        surface: surface,
        onSurface: text,
        error: const Color(0xFFB00020),
        onError: Colors.white,
      ),
      textTheme: NirvanaTypography.buildTextTheme(dark: dark),
      cardTheme: CardTheme(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(NirvanaSpacing.radius),
        ),
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(NirvanaSpacing.radius),
          borderSide: BorderSide.none,
        ),
        hintStyle: TextStyle(color: dark ? NirvanaColors.textSecondaryDark : NirvanaColors.textSecondary),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      dividerTheme: DividerThemeData(
        color: (dark ? NirvanaColors.textSecondaryDark : NirvanaColors.textSecondary).withAlpha(40),
        thickness: 1,
        space: 1,
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
        },
      ),
    );
  }
}
