import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';
import '../constants/app_text_styles.dart';
import 'fade_slide_in.dart';

/// Shared surface that keeps the tap ripple above the card background.
class _Surface extends StatelessWidget {
  const _Surface({
    required this.child,
    required this.padding,
    required this.decoration,
    required this.radius,
    this.margin,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final BoxDecoration decoration;
  final BorderRadius radius;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    Widget content = Padding(padding: padding, child: child);

    if (onTap != null) {
      content = Semantics(
        button: true,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(onTap: onTap, borderRadius: radius, child: content),
        ),
      );
    }

    return Container(margin: margin, decoration: decoration, child: content);
  }
}

/// A modern glassmorphism card with subtle gradient and border.
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? borderRadius;
  final Color? backgroundColor;
  final List<BoxShadow>? boxShadow;
  final bool hasGradient;
  final VoidCallback? onTap;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.borderRadius,
    this.backgroundColor,
    this.boxShadow,
    this.hasGradient = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(
      borderRadius ?? AppDimensions.radiusLarge,
    );
    final useGradient = hasGradient && backgroundColor == null;

    return _Surface(
      padding: padding ?? const EdgeInsets.all(AppDimensions.cardPadding),
      margin: margin,
      radius: radius,
      onTap: onTap,
      decoration: BoxDecoration(
        color: useGradient
            ? null
            : backgroundColor ??
                  AppColors.cardBackground.withValues(alpha: 0.9),
        gradient: useGradient
            ? const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.white, AppColors.background],
              )
            : null,
        borderRadius: radius,
        border: Border.all(color: AppColors.borderLight.withValues(alpha: 0.5)),
        boxShadow:
            boxShadow ??
            const [
              BoxShadow(
                color: Color(0x0A000000),
                blurRadius: 20,
                offset: Offset(0, 8),
              ),
            ],
      ),
      child: child,
    );
  }
}

/// A solid card with clean border and shadow (non-glass).
class CleanCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? borderRadius;
  final Color? color;
  final double? elevation;
  final VoidCallback? onTap;

  const CleanCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.borderRadius,
    this.color,
    this.elevation,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(
      borderRadius ?? AppDimensions.radiusLarge,
    );

    return _Surface(
      padding: padding ?? const EdgeInsets.all(AppDimensions.cardPadding),
      margin: margin,
      radius: radius,
      onTap: onTap,
      decoration: BoxDecoration(
        color: color ?? AppColors.cardBackground,
        borderRadius: radius,
        border: Border.all(color: AppColors.borderLight),
        boxShadow: [
          BoxShadow(
            color: Color((elevation ?? 0) > 0 ? 0x14000000 : 0x0A000000),
            blurRadius: elevation ?? 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}

/// A gradient button with modern styling.
class GradientButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isFullWidth;
  final LinearGradient? gradient;
  final Color? textColor;
  final double? height;
  final Widget? leadingIcon;
  final Widget? trailingIcon;

  const GradientButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isFullWidth = true,
    this.gradient,
    this.textColor,
    this.height,
    this.leadingIcon,
    this.trailingIcon,
  });

  @override
  Widget build(BuildContext context) {
    final foreground = textColor ?? AppColors.textOnPrimary;
    final fill = gradient ?? AppColors.primaryGradient;
    final radius = BorderRadius.circular(AppDimensions.radiusMedium);
    final enabled = onPressed != null || isLoading;

    final content = isLoading
        ? SizedBox(
            width: AppDimensions.iconMedium,
            height: AppDimensions.iconMedium,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: foreground,
              semanticsLabel: 'Loading',
            ),
          )
        : IconTheme.merge(
            data: IconThemeData(color: foreground),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (leadingIcon != null) ...[
                  leadingIcon!,
                  const SizedBox(width: AppDimensions.space2),
                ],
                Flexible(
                  child: Text(
                    text,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.buttonLarge.copyWith(
                      color: foreground,
                    ),
                  ),
                ),
                if (trailingIcon != null) ...[
                  const SizedBox(width: AppDimensions.space2),
                  trailingIcon!,
                ],
              ],
            ),
          );

    final button = Opacity(
      opacity: enabled ? 1 : 0.5,
      child: Container(
        height: height ?? AppDimensions.buttonHeightLarge,
        decoration: BoxDecoration(
          gradient: fill,
          borderRadius: radius,
          boxShadow: [
            BoxShadow(
              color: fill.colors.first.withValues(alpha: 0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Semantics(
          button: true,
          enabled: enabled,
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              onTap: isLoading ? null : onPressed,
              borderRadius: radius,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.space4,
                ),
                child: Center(widthFactor: 1, child: content),
              ),
            ),
          ),
        ),
      ),
    );

    if (isFullWidth) {
      return SizedBox(width: double.infinity, child: button);
    }
    return button;
  }
}

/// A modern status badge with color coding.
class StatusBadge extends StatelessWidget {
  final String label;
  final StatusType type;
  final double? height;
  final TextStyle? textStyle;

  const StatusBadge({
    super.key,
    required this.label,
    this.type = StatusType.info,
    this.height,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    final (color, icon) = switch (type) {
      StatusType.success => (AppColors.success, Icons.check_circle_rounded),
      StatusType.warning => (AppColors.warning, Icons.schedule_rounded),
      StatusType.error => (AppColors.error, Icons.cancel_rounded),
      StatusType.info => (AppColors.info, Icons.info_rounded),
      StatusType.primary => (AppColors.primaryGreen, Icons.verified_rounded),
    };

    return Container(
      constraints: BoxConstraints(minHeight: height ?? 24),
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.space2,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radiusRound),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: AppDimensions.space1),
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style:
                  textStyle ??
                  AppTextStyles.labelSmall.copyWith(
                    color: color,
                    letterSpacing: 0.4,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BadgeConfig {
  final Color backgroundColor;
  final Color textColor;
  const _BadgeConfig({required this.backgroundColor, required this.textColor});
}

enum StatusType { success, warning, error, info, primary }

/// A modern section header with title and optional action.
class SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? action;
  final VoidCallback? onActionTap;

  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.action,
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyles.headlineSmall.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: AppDimensions.space1),
                Text(
                  subtitle!,
                  style: AppTextStyles.bodySmall.copyWith(fontSize: 13),
                ),
              ],
            ],
          ),
        ),
        if (action != null) ...[
          const SizedBox(width: AppDimensions.space3),
          if (onActionTap == null)
            action!
          else
            InkWell(
              onTap: onActionTap,
              borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  minWidth: AppDimensions.minTouchTarget,
                  minHeight: AppDimensions.minTouchTarget,
                ),
                child: Center(widthFactor: 1, heightFactor: 1, child: action),
              ),
            ),
        ],
      ],
    );
  }
}

/// A modern empty state illustration.
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? action;
  final double iconSize;

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.action,
    this.iconSize = 80,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.space6),
        child: FadeSlideIn(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: iconSize,
                height: iconSize,
                decoration: const BoxDecoration(
                  color: AppColors.softMint,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: iconSize * 0.45,
                  color: AppColors.primaryGreen,
                ),
              ),
              const SizedBox(height: AppDimensions.space5),
              Text(
                title,
                textAlign: TextAlign.center,
                style: AppTextStyles.headlineSmall,
              ),
              if (subtitle != null) ...[
                const SizedBox(height: AppDimensions.space2),
                Text(
                  subtitle!,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
              if (action != null) ...[
                const SizedBox(height: AppDimensions.space6),
                action!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// A modern list item with leading avatar, title, subtitle, and trailing widget.
class ModernListItem extends StatelessWidget {
  final Widget? leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final Widget? subtitleTrailing;
  final VoidCallback? onTap;
  final Color? titleColor;
  final Color? subtitleColor;
  final EdgeInsetsGeometry? padding;
  final bool hasDivider;
  final Color? dividerColor;

  const ModernListItem({
    super.key,
    this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    this.subtitleTrailing,
    this.onTap,
    this.titleColor,
    this.subtitleColor,
    this.padding,
    this.hasDivider = true,
    this.dividerColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: AppDimensions.minTouchTarget,
              ),
              child: Padding(
                padding:
                    padding ??
                    const EdgeInsets.symmetric(
                      horizontal: AppDimensions.space4,
                      vertical: AppDimensions.space2,
                    ),
                child: Row(
                  children: [
                    if (leading != null) ...[
                      leading!,
                      const SizedBox(width: AppDimensions.space3),
                    ],
                    Expanded(child: _buildText()),
                    if (trailing != null) ...[
                      const SizedBox(width: AppDimensions.space2),
                      trailing!,
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
        if (hasDivider)
          Divider(
            height: 1,
            color: dividerColor ?? AppColors.divider,
            indent: leading != null ? 72 : 16,
            endIndent: 16,
          ),
      ],
    );
  }

  Widget _buildText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.titleLarge.copyWith(color: titleColor),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: AppDimensions.space1),
          Row(
            children: [
              Expanded(
                child: Text(
                  subtitle!,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodySmall.copyWith(
                    fontSize: 13,
                    color: subtitleColor ?? AppColors.textTertiary,
                  ),
                ),
              ),
              if (subtitleTrailing != null) subtitleTrailing!,
            ],
          ),
        ],
      ],
    );
  }
}

/// A modern stat card showing a number with label and trend.
class StatCard extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  final Color? color;
  final String? trend;
  final bool isPositiveTrend;

  const StatCard({
    super.key,
    required this.value,
    required this.label,
    required this.icon,
    this.color,
    this.trend,
    this.isPositiveTrend = true,
  });

  @override
  Widget build(BuildContext context) {
    final cardColor = color ?? AppColors.primaryGreen;
    final trendColor = isPositiveTrend ? AppColors.success : AppColors.error;

    return GlassCard(
      padding: const EdgeInsets.all(AppDimensions.space5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: cardColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(
                    AppDimensions.radiusMedium,
                  ),
                ),
                child: Icon(icon, color: cardColor, size: 24),
              ),
              if (trend != null)
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: trendColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusRound,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isPositiveTrend
                              ? Icons.trending_up_rounded
                              : Icons.trending_down_rounded,
                          size: 12,
                          color: trendColor,
                        ),
                        const SizedBox(width: AppDimensions.space1),
                        Flexible(
                          child: Text(
                            trend!,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.labelSmall.copyWith(
                              color: trendColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppDimensions.space4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(value, style: AppTextStyles.displayMedium),
          ),
          const SizedBox(height: AppDimensions.space1),
          Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(
              fontSize: 13,
              color: AppColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }
}
