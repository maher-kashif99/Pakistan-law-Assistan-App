import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';

/// Decorative Urdu brand mark shown on a soft mint pill.
///
/// Requires the `NotoNastaliqUrdu` font to be declared in `pubspec.yaml`
/// (assets/fonts/NotoNastaliqUrdu-Regular.ttf).
class UrduCalligraphy extends StatelessWidget {
  const UrduCalligraphy({
    super.key,
    this.text = defaultText,
    this.semanticLabel = defaultSemanticLabel,
    this.fontSize = 28,
  });

  /// Default brand text.
  static const String defaultText = 'قانون کنیکٹ';

  /// Screen readers may not pronounce Nastaliq Urdu correctly, so an English
  /// label is announced instead.
  static const String defaultSemanticLabel = 'Law Connect';

  /// Urdu text to display.
  final String text;

  /// Label announced by screen readers.
  final String semanticLabel;

  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel,
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.space6,
          vertical: AppDimensions.space2,
        ),
        decoration: BoxDecoration(
          color: AppColors.softMint,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
        ),
        // A single Text with an explicit RTL direction keeps the words in
        // the correct reading order. Splitting the words into separate Text
        // widgets inside a Row displays them in reversed order.
        child: Text(
          text,
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'NotoNastaliqUrdu',
            fontSize: fontSize,
            fontWeight: FontWeight.normal,
            color: AppColors.primaryGreen,
            // Nastaliq glyphs are tall; a line height of 2.0 prevents the top
            // and bottom of the letters from being clipped.
            height: 2.0,
          ),
        ),
      ),
    );
  }
}
