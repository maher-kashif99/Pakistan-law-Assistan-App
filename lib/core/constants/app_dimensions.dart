import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppDimensions {
  AppDimensions._(); // Prevents instantiation

  // Minimum touch target size
  static const double minTouchTarget = 48;

  // Spacing Scale (4px base)
  static const double space0 = 0;
  static const double space1 = 4;
  static const double space2 = 8;
  static const double space3 = 12;
  static const double space4 = 16;
  static const double space5 = 20;
  static const double space6 = 24;
  static const double space7 = 28;
  static const double space8 = 32;
  static const double space9 = 36;
  static const double space10 = 40;
  static const double space12 = 48;
  static const double space16 = 64;

  // Border Radius
  static const double radiusSmall = 8;
  static const double radiusMedium = 12;
  static const double radiusLarge = 16;
  static const double radiusXLarge = 24;
  static const double radiusRound = 50;
  static const double radiusCircle = 9999;

  // Component Dimensions
  static const double buttonHeightSmall = 40;
  static const double buttonHeightMedium = 48;
  static const double buttonHeightLarge = 54;
  static const double buttonHeightXLarge = 60;

  static const double inputHeight = 54;
  static const double inputHeightSmall = 48;

  static const double avatarSmall = 32;
  static const double avatarMedium = 48;
  static const double avatarLarge = 72;
  static const double avatarXLarge = 96;

  static const double iconSmall = 16;
  static const double iconMedium = 20;
  static const double iconLarge = 24;
  static const double iconXLarge = 32;
  static const double iconXXLarge = 48;

  // Card & Container
  static const double cardElevation = 0;
  static const double cardBorderWidth = 1;
  static const double cardPadding = 16;
  static const double cardPaddingLarge = 20;

  // Screen Padding
  static const double screenPaddingHorizontal = 24;
  static const double screenPaddingVertical = 20;
  static const double screenPaddingHorizontalSmall = 16;

  // Bottom Navigation
  static const double bottomNavHeight = 80;
  static const double bottomNavItemSpacing = 4;

  // App Bar
  static const double appBarHeight = 64;
  static const double appBarHeightExtended = 120;

  // Chip
  static const double chipHeight = 32;
  static const double chipHorizontalPadding = 12;

  // Badge
  static const double badgeMinSize = 18;
  static const double badgePadding = 4;

  // Divider
  static const double dividerThickness = 1;
  static const double dividerIndent = 0;
  static const double dividerEndIndent = 0;

  // Animation
  static const Duration animationFast = Duration(milliseconds: 150);
  static const Duration animationMedium = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);

  // Shadow
  static const List<BoxShadow> shadowSmall = [
    BoxShadow(
      color: AppColors.shadowLight,
      blurRadius: 4,
      offset: Offset(0, 1),
    ),
  ];

  static const List<BoxShadow> shadowMedium = [
    BoxShadow(
      color: AppColors.shadowLight,
      blurRadius: 8,
      offset: Offset(0, 2),
    ),
    BoxShadow(color: Color(0x0A000000), blurRadius: 16, offset: Offset(0, 4)),
  ];

  static const List<BoxShadow> shadowLarge = [
    BoxShadow(
      color: AppColors.shadowLight,
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
    BoxShadow(color: Color(0x0A000000), blurRadius: 32, offset: Offset(0, 8)),
  ];
}
