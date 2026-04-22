import 'package:flutter/material.dart';

/// Nirvana Design System — Color tokens.
/// Rule: only ONE accent may be active at a time.
abstract final class NirvanaColors {
  // ── Backgrounds ──────────────────────────────────────────────────────────
  static const Color base = Color(0xFFF5F1E8);    // שמנת
  static const Color surface = Color(0xFFEAE4D8); // אבן

  // ── Text ─────────────────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF4E4A45);   // Warm Gray
  static const Color textSecondary = Color(0xFF7A746B); // Secondary

  // ── Accent (single) ──────────────────────────────────────────────────────
  static const Color accent = Color(0xFF7FA38A);    // Sage accent
  static const Color sage = Color(0xFFA8B7A1);      // Sage (lighter)
  static const Color blueGray = Color(0xFF8FA0B2);  // Blue Gray

  // ── Dark theme counterparts ───────────────────────────────────────────────
  static const Color baseDark = Color(0xFF1E1C1A);
  static const Color surfaceDark = Color(0xFF2A2825);
  static const Color textPrimaryDark = Color(0xFFE8E4DC);
  static const Color textSecondaryDark = Color(0xFF9B958C);
}
