import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Brand palette
  static const Color primary = Color(0xFF0D9488); // Vibrant Teal
  static const Color primaryLight = Color(0xFFCCFBF1);
  static const Color primaryDark = Color(0xFF0F766E);
  static const Color primaryDeep = Color(0xFF115E59);
  static const Color secondary = Color(0xFFF59E0B); // Warm Amber
  static const Color secondaryLight = Color(0xFFFEF3C7);
  static const Color accent = Color(0xFF10B981); // Fresh Emerald

  // Gradients
  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF0D9488), Color(0xFF0F766E), Color(0xFF115E59)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Neutrals
  static const Color background = Color(0xFFF4F7F9);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF1F5F9);
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textMuted = Color(0xFF94A3B8);
  static const Color border = Color(0xFFE2E8F0);

  // Status
  static const Color available = Color(0xFF15803D);
  static const Color availableBg = Color(0xFFDCFCE7);
  static const Color borrowed = Color(0xFFC2410C);
  static const Color borrowedBg = Color(0xFFFFEDD5);
  static const Color pending = Color(0xFF1D4ED8);
  static const Color pendingBg = Color(0xFFDBEAFE);
  static const Color error = Color(0xFFDC2626);

  // Subtle card shadow
  static const List<BoxShadow> softShadow = [
    BoxShadow(
      color: Color(0x0D0F172A),
      blurRadius: 16,
      offset: Offset(0, 6),
    ),
  ];
}
