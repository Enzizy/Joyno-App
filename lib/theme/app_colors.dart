import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary brand colors
  static const Color background = Color(0xFF090909);
  static const Color surface = Color(0xFF111111);
  static const Color surfaceLight = Color(0xFF1A1A1A);
  static const Color cardBackground = Color(0xFF151515);

  // Accent colors inspired by joynomedia.com (gold + noir)
  static const Color electricBlue = Color(0xFFD4AF37);
  static const Color purple = Color(0xFFB78B2E);
  static const Color magenta = Color(0xFFF2C94C);
  static const Color cyan = Color(0xFFFFE8A3);

  // Text colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFD7D1BF);
  static const Color textMuted = Color(0xFF8E876F);

  // Status colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [electricBlue, magenta, purple],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient subtleGradient = LinearGradient(
    colors: [Color(0xFF1B1B1B), Color(0xFF090909)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0x26D4AF37), Color(0x18F2C94C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient blueToPerple = LinearGradient(
    colors: [electricBlue, purple],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient blueToPurple = blueToPerple;

  static const LinearGradient purpleToMagenta = LinearGradient(
    colors: [purple, magenta],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  // Glass effect colors
  static Color glassBackground = const Color(0x14D4AF37);
  static Color glassBorder = const Color(0x33D4AF37);
}
