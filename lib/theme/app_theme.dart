import 'package:flutter/material.dart';

class NirvanaColors {
  // Light theme
  static const Color base = Color(0xFFF5F1E8);
  static const Color surface = Color(0xFFEAE4D8);
  static const Color warmGrayText = Color(0xFF4E4A45);
  static const Color secondaryText = Color(0xFF7A746B);
  static const Color sage = Color(0xFFA8B7A1);
  static const Color blueGray = Color(0xFF8FA0B2);
  static const Color accent = Color(0xFF7FA38A);

  // Dark theme
  static const Color baseDark = Color(0xFF1C1B18);
  static const Color surfaceDark = Color(0xFF2A2823);
  static const Color warmGrayTextDark = Color(0xFFE8E4DC);
  static const Color secondaryTextDark = Color(0xFFA8A299);
  static const Color accentDark = Color(0xFF7FA38A);
}

class NirvanaTextStyles {
  static const String fontFamily = 'Inter';

  static const TextStyle greeting = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    height: 1.3,
  );

  static const TextStyle time = TextStyle(
    fontSize: 40,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    height: 1.1,
  );

  static const TextStyle date = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
  );

  static const TextStyle appItem = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
  );

  static const TextStyle secondary = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
  );
}

class AppTheme {
  static ThemeData light() {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: NirvanaColors.base,
      colorScheme: const ColorScheme.light(
        surface: NirvanaColors.surface,
        primary: NirvanaColors.accent,
        onSurface: NirvanaColors.warmGrayText,
        onPrimary: Colors.white,
      ),
      textTheme: TextTheme(
        bodyLarge: NirvanaTextStyles.appItem.copyWith(
          color: NirvanaColors.warmGrayText,
        ),
        bodyMedium: NirvanaTextStyles.secondary.copyWith(
          color: NirvanaColors.secondaryText,
        ),
        displayLarge: NirvanaTextStyles.time.copyWith(
          color: NirvanaColors.warmGrayText,
        ),
        titleLarge: NirvanaTextStyles.greeting.copyWith(
          color: NirvanaColors.warmGrayText,
        ),
      ),
      splashColor: Colors.transparent,
      highlightColor: NirvanaColors.surface,
      useMaterial3: true,
    );
  }

  static ThemeData dark() {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: NirvanaColors.baseDark,
      colorScheme: const ColorScheme.dark(
        surface: NirvanaColors.surfaceDark,
        primary: NirvanaColors.accentDark,
        onSurface: NirvanaColors.warmGrayTextDark,
        onPrimary: Colors.white,
      ),
      textTheme: TextTheme(
        bodyLarge: NirvanaTextStyles.appItem.copyWith(
          color: NirvanaColors.warmGrayTextDark,
        ),
        bodyMedium: NirvanaTextStyles.secondary.copyWith(
          color: NirvanaColors.secondaryTextDark,
        ),
        displayLarge: NirvanaTextStyles.time.copyWith(
          color: NirvanaColors.warmGrayTextDark,
        ),
        titleLarge: NirvanaTextStyles.greeting.copyWith(
          color: NirvanaColors.warmGrayTextDark,
        ),
      ),
      splashColor: Colors.transparent,
      highlightColor: NirvanaColors.surfaceDark,
      useMaterial3: true,
    );
  }
}
