import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final List<BoxShadow>? shadows;
  final Border? border;
  final double? elevation;
  final BorderRadius? borderRadius;
  final VoidCallback? onTap;
  final bool isSelected;
  final Color? selectedColor;
  final Color? selectedBorderColor;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.color,
    this.shadows,
    this.border,
    this.elevation,
    this.borderRadius,
    this.onTap,
    this.isSelected = false,
    this.selectedColor,
    this.selectedBorderColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final radius =
        borderRadius ?? BorderRadius.circular(AppDimensions.radiusLarge);
    final cardColor = isSelected
        ? (selectedColor ?? AppColors.softMint)
        : (color ?? theme.cardTheme.color ?? AppColors.cardBackground);
    final cardShadows =
        shadows ??
        ((elevation ?? 0) > 0
            ? AppDimensions.shadowMedium
            : AppDimensions.shadowSmall);
    final cardBorder =
        border ??
        (isSelected
            ? Border.all(
                color: selectedBorderColor ?? AppColors.primaryGreen,
                width: 2,
              )
            : Border.all(
                color: AppColors.borderLight,
                width: AppDimensions.cardBorderWidth,
              ));

    Widget content = Padding(
      padding: padding ?? const EdgeInsets.all(AppDimensions.cardPadding),
      child: child,
    );

    // The Material sits above the card color so the ripple stays visible.
    if (onTap != null) {
      content = Semantics(
        button: true,
        selected: isSelected,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(onTap: onTap, borderRadius: radius, child: content),
        ),
      );
    }

    return AnimatedContainer(
      duration: MediaQuery.of(context).disableAnimations
          ? Duration.zero
          : AppDimensions.animationFast,
      margin: margin,
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: radius,
        border: cardBorder,
        boxShadow: cardShadows,
      ),
      child: content,
    );
  }
}

class AppCardHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTrailingTap;

  const AppCardHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTrailingTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        if (leading != null) ...[
          leading!,
          const SizedBox(width: AppDimensions.space3),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: textTheme.titleLarge,
              ),
              if (subtitle != null) ...[
                const SizedBox(height: AppDimensions.space1),
                Text(subtitle!, style: textTheme.bodySmall),
              ],
            ],
          ),
        ),
        if (trailing != null) _buildTrailing(),
      ],
    );
  }

  Widget _buildTrailing() {
    if (onTrailingTap == null) return trailing!;

    return InkWell(
      onTap: onTrailingTap,
      customBorder: const CircleBorder(),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minWidth: AppDimensions.minTouchTarget,
          minHeight: AppDimensions.minTouchTarget,
        ),
        child: Center(widthFactor: 1, heightFactor: 1, child: trailing),
      ),
    );
  }
}

class AppCardSection extends StatelessWidget {
  final String title;
  final List<Widget> children;
  final EdgeInsetsGeometry? padding;
  final bool showDivider;

  const AppCardSection({
    super.key,
    required this.title,
    required this.children,
    this.padding,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showDivider)
          const Divider(height: AppDimensions.space4, color: AppColors.divider),
        Padding(
          padding:
              padding ??
              const EdgeInsets.symmetric(
                horizontal: AppDimensions.space4,
                vertical: AppDimensions.space2,
              ),
          child: Text(title, style: Theme.of(context).textTheme.labelLarge),
        ),
        ...children,
      ],
    );
  }
}

class AppCardAction extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onTap;
  final Color? color;
  final bool isDestructive;
  final MainAxisAlignment alignment;

  const AppCardAction({
    super.key,
    required this.label,
    this.icon,
    this.onTap,
    this.color,
    this.isDestructive = false,
    this.alignment = MainAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    final baseColor =
        color ?? (isDestructive ? AppColors.error : AppColors.primaryGreen);
    final actionColor = onTap == null ? AppColors.textTertiary : baseColor;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minHeight: AppDimensions.minTouchTarget,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.space4,
            vertical: AppDimensions.space3,
          ),
          child: Row(
            // A non-start alignment needs the full width to take effect.
            mainAxisSize: alignment == MainAxisAlignment.start
                ? MainAxisSize.min
                : MainAxisSize.max,
            mainAxisAlignment: alignment,
            children: [
              if (icon != null) ...[
                Icon(icon, size: AppDimensions.iconMedium, color: actionColor),
                const SizedBox(width: AppDimensions.space2),
              ],
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: actionColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
