import 'package:flutter/material.dart';

class AppColors {
  AppColors._(); // Prevents instantiation

  // Primary Colors - Deep Pakistan Green
  static const Color primaryGreen = Color(0xFF075E3B);
  static const Color primaryGreenDark = Color(0xFF054A2E);
  static const Color primaryGreenLight = Color(0xFF0A7A4A);
  static const Color flagGreen = Color(0xFF01411C);

  // Supporting Colors
  static const Color softMint = Color(0xFFE8F5EE);
  static const Color softMintLight = Color(0xFFF0FAF3);
  static const Color goldAccent = Color(0xFFA14A08);
  static const Color goldAccentDark = Color(0xFF92400E);
  static const Color goldAccentLight = Color(
    0xFFFFE8A0,
  ); // For green backgrounds

  // Neutrals
  static const Color white = Colors.white;
  static const Color background = Color(0xFFF8FAF7);
  static const Color cardBackground = white;
  static const Color surfaceVariant = Color(0xFFF1F5F2);

  // Text Colors
  static const Color textPrimary = Color(0xFF102A20);
  static const Color textSecondary = Color(0xFF3D5A4A);
  static const Color textTertiary = Color(0xFF5B6875);
  static const Color textOnPrimary = white;
  static const Color textHint = Color(0xFF5B6B62);

  // Status Colors
  static const Color success = Color(0xFF047857);
  static const Color successLight = Color(0xFFD1FAE5);
  static const Color warning = Color(0xFF9A3412);
  static const Color warningLight = Color(0xFFFEF3C7);
  static const Color error = Color(0xFFB91C1C);
  static const Color errorLight = Color(0xFFFEE2E2);
  static const Color info = Color(0xFF0369A1);
  static const Color infoLight = Color(0xFFE0F2FE);

  // Status Badge Colors
  static const Color confirmed = success;
  static const Color inProgress = info;
  static const Color documentsPending = warning;
  static const Color cancelled = error;
  static const Color completed = success;

  // Borders & Dividers
  static const Color borderLight = Color(0xFFD8E2DC);
  static const Color borderMedium = Color(0xFFCBD5E1);
  static const Color borderInput = Color(0xFF7A8A80);
  static const Color divider = Color(0xFFE2E8F0);

  // Shadows
  static const Color shadowLight = Color(0x14000000);
  static const Color shadowMedium = Color(0x1F000000);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryGreen, primaryGreenDark],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [goldAccent, goldAccentDark],
  );

  static const LinearGradient welcomeGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [flagGreen, primaryGreen, flagGreen],
  );
}
