import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

/// Nirvana Design System — Typography.
/// Allowed weights: Regular (400) + SemiBold (600) only.
abstract final class NirvanaTypography {
  static TextTheme buildTextTheme({bool dark = false}) {
    final Color primary = dark ? NirvanaColors.textPrimaryDark : NirvanaColors.textPrimary;
    final Color secondary = dark ? NirvanaColors.textSecondaryDark : NirvanaColors.textSecondary;

    return GoogleFonts.rubikTextTheme().copyWith(
      // Greeting — 24sp SemiBold
      headlineMedium: GoogleFonts.rubik(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: primary,
        height: 1.3,
      ),
      // Time — 40sp Regular
      displayLarge: GoogleFonts.rubik(
        fontSize: 40,
        fontWeight: FontWeight.w400,
        color: primary,
        letterSpacing: -0.5,
      ),
      // Date — 16sp Regular
      bodyLarge: GoogleFonts.rubik(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: secondary,
      ),
      // App item — 18sp Regular
      titleMedium: GoogleFonts.rubik(
        fontSize: 18,
        fontWeight: FontWeight.w400,
        color: primary,
        height: 1.4,
      ),
      // Secondary / help text — 14sp Regular
      bodySmall: GoogleFonts.rubik(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: secondary,
      ),
      // Labels (buttons, chips) — 14sp SemiBold
      labelMedium: GoogleFonts.rubik(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: primary,
      ),
    );
  }
}
