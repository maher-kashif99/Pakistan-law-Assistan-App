import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';
import '../constants/app_text_styles.dart';

/// Central Material 3 theme for the Pakistan Law Assistant app.
///
/// All screens are designed on light surfaces, so the app uses one consistent
/// light theme. [darkTheme] intentionally returns the same theme, which stops
/// the operating system's dark mode from producing white-on-white text.
///
/// NOTE: Buttons (Elevated, Filled, Outlined) are full width by default.
/// When a button is placed inside a Row or a dialog, override its width:
/// `style: ElevatedButton.styleFrom(minimumSize: const Size(88, 48))`.
class AppTheme {
  AppTheme._();

  /// Built once and cached, instead of being rebuilt on every access.
  static final ThemeData lightTheme = _buildLightTheme();

  /// Same as [lightTheme] until every screen supports a real dark palette.
  static final ThemeData darkTheme = lightTheme;

  // ---------------------------------------------------------------------------
  // Shared helpers
  // ---------------------------------------------------------------------------

  static RoundedRectangleBorder _roundedShape([double? radius]) {
    return RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius ?? AppDimensions.radiusMedium),
    );
  }

  static OutlineInputBorder _inputBorder(Color color, [double width = 1]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  /// Soft mint feedback for pressed, hovered and keyboard-focused controls.
  static WidgetStateProperty<Color?> _softOverlay() {
    return WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.pressed)) return AppColors.softMint;
      if (states.contains(WidgetState.hovered) ||
          states.contains(WidgetState.focused)) {
        return AppColors.softMintLight;
      }
      return null;
    });
  }

  // ---------------------------------------------------------------------------
  // Light theme
  // ---------------------------------------------------------------------------

  static ThemeData _buildLightTheme() {
    return ThemeData(
      useMaterial3: true,
      fontFamily: AppTextStyles.fontFamilyPrimary,
      brightness: Brightness.light,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primaryGreen,
        onPrimary: AppColors.textOnPrimary,
        primaryContainer: AppColors.softMint,
        onPrimaryContainer: AppColors.textPrimary,
        secondary: AppColors.goldAccent,
        // goldAccent is a dark amber, so white text is required for contrast.
        onSecondary: Colors.white,
        secondaryContainer: AppColors.goldAccentLight,
        onSecondaryContainer: AppColors.textPrimary,
        tertiary: AppColors.info,
        onTertiary: Colors.white,
        error: AppColors.error,
        onError: Colors.white,
        errorContainer: AppColors.errorLight,
        onErrorContainer: AppColors.error,
        surface: AppColors.cardBackground,
        onSurface: AppColors.textPrimary,
        surfaceContainerHighest: AppColors.surfaceVariant,
        onSurfaceVariant: AppColors.textSecondary,
        outline: AppColors.borderInput,
        outlineVariant: AppColors.divider,
        shadow: Colors.black,
        // The modal barrier is derived from scrim; it must be opaque black
        // (the framework applies its own opacity), otherwise dialogs and
        // bottom sheets get an almost invisible barrier.
        scrim: Colors.black,
        inverseSurface: AppColors.textPrimary,
        onInverseSurface: AppColors.white,
        inversePrimary: AppColors.softMint,
      ),

      // Text selection and cursor: dark text with a green cursor.
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: AppColors.primaryGreen,
        selectionColor: AppColors.primaryGreen.withValues(alpha: 0.3),
        selectionHandleColor: AppColors.primaryGreen,
      ),

      scaffoldBackgroundColor: AppColors.background,

      // App bar
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.cardBackground,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 1,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        titleTextStyle: AppTextStyles.headlineMedium,
        toolbarHeight: AppDimensions.appBarHeight,
        iconTheme: const IconThemeData(
          color: AppColors.textPrimary,
          size: AppDimensions.iconLarge,
        ),
        actionsIconTheme: const IconThemeData(
          color: AppColors.textPrimary,
          size: AppDimensions.iconMedium,
        ),
        shape: const Border(
          bottom: BorderSide(
            color: AppColors.divider,
            width: AppDimensions.dividerThickness,
          ),
        ),
      ),

      // Bottom navigation bar (Material 2 style)
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.cardBackground,
        selectedItemColor: AppColors.primaryGreen,
        unselectedItemColor: AppColors.textTertiary,
        selectedLabelStyle: AppTextStyles.labelSmall,
        unselectedLabelStyle: AppTextStyles.labelSmall,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
        selectedIconTheme: const IconThemeData(size: AppDimensions.iconMedium),
        unselectedIconTheme: const IconThemeData(
          size: AppDimensions.iconMedium,
        ),
        landscapeLayout: BottomNavigationBarLandscapeLayout.centered,
        showSelectedLabels: true,
        showUnselectedLabels: true,
      ),

      // Navigation bar (Material 3)
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.cardBackground,
        indicatorColor: AppColors.softMint,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return AppTextStyles.labelSmall.copyWith(
            color: selected ? AppColors.primaryGreen : AppColors.textTertiary,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? AppColors.primaryGreen : AppColors.textTertiary,
            size: AppDimensions.iconMedium,
          );
        }),
        height: AppDimensions.bottomNavHeight,
        elevation: 8,
        surfaceTintColor: Colors.transparent,
      ),

      // Card
      cardTheme: CardThemeData(
        color: AppColors.cardBackground,
        elevation: AppDimensions.cardElevation,
        surfaceTintColor: Colors.transparent,
        shadowColor: AppColors.shadowLight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
          side: const BorderSide(
            color: AppColors.borderLight,
            width: AppDimensions.cardBorderWidth,
          ),
        ),
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
      ),

      // Elevated button
      elevatedButtonTheme: ElevatedButtonThemeData(
        style:
            ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryGreen,
              foregroundColor: AppColors.textOnPrimary,
              disabledBackgroundColor: AppColors.divider,
              disabledForegroundColor: AppColors.textTertiary,
              elevation: 0,
              shadowColor: Colors.transparent,
              surfaceTintColor: Colors.transparent,
              minimumSize: const Size(
                double.infinity,
                AppDimensions.buttonHeightLarge,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.space6,
                vertical: AppDimensions.space3,
              ),
              shape: _roundedShape(),
              textStyle: AppTextStyles.buttonLarge,
            ).copyWith(
              overlayColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.pressed)) {
                  return AppColors.primaryGreenDark.withValues(alpha: 0.1);
                }
                if (states.contains(WidgetState.hovered) ||
                    states.contains(WidgetState.focused)) {
                  return AppColors.primaryGreenDark.withValues(alpha: 0.05);
                }
                return null;
              }),
            ),
      ),

      // Outlined button
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primaryGreen,
          backgroundColor: AppColors.cardBackground,
          disabledForegroundColor: AppColors.textTertiary,
          elevation: 0,
          shadowColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          minimumSize: const Size(
            double.infinity,
            AppDimensions.buttonHeightLarge,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.space6,
            vertical: AppDimensions.space3,
          ),
          // A green border keeps the button clearly visible on light surfaces.
          side: const BorderSide(color: AppColors.primaryGreen, width: 1.5),
          shape: _roundedShape(),
          textStyle: AppTextStyles.buttonLarge.copyWith(
            color: AppColors.primaryGreen,
          ),
        ).copyWith(overlayColor: _softOverlay()),
      ),

      // Text button
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primaryGreen,
          backgroundColor: Colors.transparent,
          disabledForegroundColor: AppColors.textTertiary,
          elevation: 0,
          shadowColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          minimumSize: const Size(88, AppDimensions.minTouchTarget),
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.space4,
            vertical: AppDimensions.space2,
          ),
          shape: _roundedShape(),
          textStyle: AppTextStyles.labelLarge.copyWith(
            color: AppColors.primaryGreen,
          ),
        ).copyWith(overlayColor: _softOverlay()),
      ),

      // Filled button (Material 3)
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primaryGreen,
          foregroundColor: AppColors.textOnPrimary,
          disabledBackgroundColor: AppColors.divider,
          disabledForegroundColor: AppColors.textTertiary,
          elevation: 0,
          minimumSize: const Size(
            double.infinity,
            AppDimensions.buttonHeightLarge,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.space6,
            vertical: AppDimensions.space3,
          ),
          shape: _roundedShape(),
          textStyle: AppTextStyles.buttonLarge,
        ),
      ),

      // Input decoration
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.cardBackground,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.space4,
          vertical: AppDimensions.space3,
        ),
        hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
        labelStyle: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.textSecondary,
        ),
        floatingLabelStyle: AppTextStyles.labelMedium.copyWith(
          color: AppColors.primaryGreen,
        ),
        errorStyle: AppTextStyles.bodySmall.copyWith(color: AppColors.error),
        helperStyle: AppTextStyles.bodySmall.copyWith(
          color: AppColors.textTertiary,
        ),
        counterStyle: AppTextStyles.bodySmall.copyWith(
          color: AppColors.textTertiary,
        ),
        prefixIconColor: AppColors.primaryGreen,
        suffixIconColor: AppColors.textTertiary,
        // borderInput meets the 3:1 non-text contrast requirement.
        border: _inputBorder(AppColors.borderInput),
        enabledBorder: _inputBorder(AppColors.borderInput),
        focusedBorder: _inputBorder(AppColors.primaryGreen, 2),
        errorBorder: _inputBorder(AppColors.error),
        focusedErrorBorder: _inputBorder(AppColors.error, 2),
        disabledBorder: _inputBorder(AppColors.divider),
      ),

      // Chip
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.surfaceVariant,
        disabledColor: AppColors.divider,
        selectedColor: AppColors.softMint,
        secondarySelectedColor: AppColors.goldAccentLight,
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.chipHorizontalPadding,
          vertical: AppDimensions.space1,
        ),
        labelStyle: AppTextStyles.labelMedium.copyWith(
          color: AppColors.textPrimary,
        ),
        secondaryLabelStyle: AppTextStyles.labelMedium.copyWith(
          color: AppColors.primaryGreen,
        ),
        brightness: Brightness.light,
        elevation: 0,
        pressElevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusRound),
          side: const BorderSide(color: AppColors.borderLight),
        ),
        selectedShadowColor: Colors.transparent,
        checkmarkColor: AppColors.primaryGreen,
      ),

      // Divider
      dividerTheme: const DividerThemeData(
        color: AppColors.divider,
        thickness: AppDimensions.dividerThickness,
        space: AppDimensions.space4,
        indent: AppDimensions.dividerIndent,
        endIndent: AppDimensions.dividerEndIndent,
      ),

      // List tile
      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.space4,
          vertical: AppDimensions.space1,
        ),
        shape: _roundedShape(),
        tileColor: Colors.transparent,
        selectedTileColor: AppColors.softMint,
        iconColor: AppColors.textTertiary,
        textColor: AppColors.textPrimary,
        titleTextStyle: AppTextStyles.bodyLarge,
        subtitleTextStyle: AppTextStyles.bodySmall,
        leadingAndTrailingTextStyle: AppTextStyles.bodySmall,
        minLeadingWidth: 40,
        horizontalTitleGap: AppDimensions.space3,
        minVerticalPadding: AppDimensions.space2,
      ),

      // Dialog
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.cardBackground,
        elevation: 8,
        surfaceTintColor: Colors.transparent,
        shape: _roundedShape(AppDimensions.radiusXLarge),
        titleTextStyle: AppTextStyles.headlineSmall,
        contentTextStyle: AppTextStyles.bodyMedium,
        insetPadding: const EdgeInsets.all(AppDimensions.space4),
      ),

      // Bottom sheet
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.cardBackground,
        elevation: 8,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppDimensions.radiusXLarge),
          ),
        ),
        modalBackgroundColor: AppColors.cardBackground,
        dragHandleColor: AppColors.textTertiary,
        showDragHandle: true,
        clipBehavior: Clip.antiAlias,
      ),

      // Snack bar
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.textPrimary,
        contentTextStyle: AppTextStyles.bodyMedium.copyWith(
          color: Colors.white,
        ),
        // The snack bar background is dark, so the light gold variant is used.
        actionTextColor: AppColors.goldAccentLight,
        behavior: SnackBarBehavior.floating,
        shape: _roundedShape(),
        elevation: 4,
        showCloseIcon: true,
        closeIconColor: Colors.white70,
      ),

      // Floating action button
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: AppColors.textOnPrimary,
        elevation: 4,
        focusElevation: 6,
        hoverElevation: 6,
        highlightElevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusRound),
        ),
        extendedPadding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.space6,
          vertical: AppDimensions.space3,
        ),
        extendedTextStyle: AppTextStyles.buttonLarge,
        extendedIconLabelSpacing: AppDimensions.space2,
      ),

      // Tab bar
      tabBarTheme: TabBarThemeData(
        labelColor: AppColors.primaryGreen,
        unselectedLabelColor: AppColors.textTertiary,
        indicatorColor: AppColors.primaryGreen,
        indicatorSize: TabBarIndicatorSize.label,
        labelStyle: AppTextStyles.labelLarge,
        unselectedLabelStyle: AppTextStyles.labelLarge,
        dividerColor: Colors.transparent,
        overlayColor: _softOverlay(),
      ),

      // Progress indicators
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.primaryGreen,
        linearTrackColor: AppColors.softMint,
        circularTrackColor: AppColors.softMint,
      ),

      // Slider
      sliderTheme: SliderThemeData(
        activeTrackColor: AppColors.primaryGreen,
        inactiveTrackColor: AppColors.softMint,
        thumbColor: AppColors.primaryGreen,
        overlayColor: AppColors.primaryGreen.withValues(alpha: 0.12),
        valueIndicatorColor: AppColors.primaryGreen,
        valueIndicatorTextStyle: AppTextStyles.labelSmall.copyWith(
          color: Colors.white,
        ),
        trackHeight: 4,
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
        overlayShape: const RoundSliderOverlayShape(overlayRadius: 20),
      ),

      // Switch
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.primaryGreen;
          }
          return AppColors.textTertiary;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.softMint;
          }
          return AppColors.divider;
        }),
        trackOutlineColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.primaryGreen;
          }
          return AppColors.borderInput;
        }),
        overlayColor: _softOverlay(),
      ),

      // Checkbox
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.primaryGreen;
          }
          return Colors.transparent;
        }),
        checkColor: WidgetStateProperty.all(AppColors.textOnPrimary),
        // An unchecked box needs a visible border (borderLight was nearly
        // invisible on white surfaces).
        side: WidgetStateBorderSide.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const BorderSide(color: AppColors.primaryGreen, width: 1.5);
          }
          return const BorderSide(color: AppColors.borderInput, width: 1.5);
        }),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
        ),
        overlayColor: _softOverlay(),
        visualDensity: VisualDensity.compact,
      ),

      // Radio
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.primaryGreen;
          }
          return AppColors.textTertiary;
        }),
        overlayColor: _softOverlay(),
        visualDensity: VisualDensity.compact,
      ),

      // Tooltip
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: AppColors.textPrimary,
          borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
        ),
        textStyle: AppTextStyles.bodySmall.copyWith(color: Colors.white),
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.space3,
          vertical: AppDimensions.space2,
        ),
        preferBelow: true,
        verticalOffset: 24,
      ),

      // Menu (MenuAnchor)
      menuTheme: MenuThemeData(
        style: MenuStyle(
          backgroundColor: WidgetStateProperty.all(AppColors.cardBackground),
          surfaceTintColor: WidgetStateProperty.all(Colors.transparent),
          elevation: WidgetStateProperty.all(8),
          shadowColor: WidgetStateProperty.all(AppColors.shadowMedium),
          shape: WidgetStateProperty.all(_roundedShape()),
          padding: WidgetStateProperty.all(
            const EdgeInsets.symmetric(vertical: AppDimensions.space2),
          ),
        ),
      ),

      // Popup menu (PopupMenuButton and dropdown menus)
      popupMenuTheme: PopupMenuThemeData(
        color: AppColors.cardBackground,
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        shadowColor: AppColors.shadowMedium,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
          side: const BorderSide(color: AppColors.borderLight),
        ),
        textStyle: AppTextStyles.bodyMedium,
      ),

      // Expansion tile
      expansionTileTheme: ExpansionTileThemeData(
        backgroundColor: AppColors.cardBackground,
        collapsedBackgroundColor: AppColors.cardBackground,
        textColor: AppColors.textPrimary,
        collapsedTextColor: AppColors.textPrimary,
        iconColor: AppColors.textTertiary,
        collapsedIconColor: AppColors.textTertiary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
          side: const BorderSide(color: AppColors.borderLight),
        ),
        collapsedShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
          side: const BorderSide(color: AppColors.borderLight),
        ),
        tilePadding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.space4,
        ),
        childrenPadding: const EdgeInsets.fromLTRB(
          AppDimensions.space4,
          0,
          AppDimensions.space4,
          AppDimensions.space4,
        ),
      ),

      // Text theme
      textTheme:
          TextTheme(
            displayLarge: AppTextStyles.displayLarge,
            displayMedium: AppTextStyles.displayMedium,
            displaySmall: AppTextStyles.displaySmall,
            headlineLarge: AppTextStyles.headlineLarge,
            headlineMedium: AppTextStyles.headlineMedium,
            headlineSmall: AppTextStyles.headlineSmall,
            titleLarge: AppTextStyles.titleLarge,
            titleMedium: AppTextStyles.titleMedium,
            titleSmall: AppTextStyles.titleSmall,
            bodyLarge: AppTextStyles.bodyLarge,
            bodyMedium: AppTextStyles.bodyMedium,
            bodySmall: AppTextStyles.bodySmall,
            labelLarge: AppTextStyles.labelLarge,
            labelMedium: AppTextStyles.labelMedium,
            labelSmall: AppTextStyles.labelSmall,
          ).apply(
            bodyColor: AppColors.textPrimary,
            displayColor: AppColors.textPrimary,
          ),

      // Icon themes
      iconTheme: const IconThemeData(
        color: AppColors.textPrimary,
        size: AppDimensions.iconLarge,
      ),
      primaryIconTheme: const IconThemeData(
        color: AppColors.textOnPrimary,
        size: AppDimensions.iconLarge,
      ),

      // Scrollbar
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStateProperty.all(
          AppColors.textTertiary.withValues(alpha: 0.6),
        ),
        trackColor: WidgetStateProperty.all(Colors.transparent),
        thickness: WidgetStateProperty.all(6),
        radius: const Radius.circular(AppDimensions.radiusRound),
        crossAxisMargin: 4,
        mainAxisMargin: 4,
        interactive: true,
      ),

      // Page transitions: native feel per platform. Android uses the Material
      // zoom transition instead of the iOS slide with edge-swipe behaviour.
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: ZoomPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.linux: ZoomPageTransitionsBuilder(),
          TargetPlatform.windows: ZoomPageTransitionsBuilder(),
        },
      ),

      visualDensity: VisualDensity.adaptivePlatformDensity,

      // Keeps every tappable control at least 48dp.
      materialTapTargetSize: MaterialTapTargetSize.padded,
    );
  }
}
