import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';
import '../constants/app_text_styles.dart';

class AppChip extends StatelessWidget {
  final String label;
  final IconData? icon;
  final Widget? avatar;
  final bool isSelected;
  final bool isDisabled;
  final VoidCallback? onTap;
  final VoidCallback? onDeleted;
  final ChipType type;
  final Color? backgroundColor;
  final Color? selectedColor;
  final Color? labelColor;
  final Color? selectedLabelColor;
  final BorderSide? borderSide;

  const AppChip({
    super.key,
    required this.label,
    this.icon,
    this.avatar,
    this.isSelected = false,
    this.isDisabled = false,
    this.onTap,
    this.onDeleted,
    this.type = ChipType.filter,
    this.backgroundColor,
    this.selectedColor,
    this.labelColor,
    this.selectedLabelColor,
    this.borderSide,
  });

  factory AppChip.filter({
    Key? key,
    required String label,
    bool isSelected = false,
    VoidCallback? onTap,
    IconData? icon,
  }) {
    return AppChip(
      key: key,
      label: label,
      icon: icon,
      isSelected: isSelected,
      onTap: onTap,
      type: ChipType.filter,
    );
  }

  factory AppChip.input({
    Key? key,
    required String label,
    VoidCallback? onDeleted,
    Widget? avatar,
  }) {
    return AppChip(
      key: key,
      label: label,
      avatar: avatar,
      onDeleted: onDeleted,
      type: ChipType.input,
    );
  }

  factory AppChip.choice({
    Key? key,
    required String label,
    bool isSelected = false,
    VoidCallback? onTap,
  }) {
    return AppChip(
      key: key,
      label: label,
      isSelected: isSelected,
      onTap: onTap,
      type: ChipType.choice,
    );
  }

  factory AppChip.action({
    Key? key,
    required String label,
    VoidCallback? onTap,
    IconData? icon,
  }) {
    return AppChip(
      key: key,
      label: label,
      icon: icon,
      onTap: onTap,
      type: ChipType.action,
    );
  }

  factory AppChip.badge({
    Key? key,
    required String label,
    Color? backgroundColor,
    Color? labelColor,
  }) {
    return AppChip(
      key: key,
      label: label,
      backgroundColor: backgroundColor,
      labelColor: labelColor,
      type: ChipType.badge,
    );
  }

  @override
  Widget build(BuildContext context) {
    return type == ChipType.badge ? _buildBadge() : _buildChip(context);
  }

  Widget _buildBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.chipHorizontalPadding,
        vertical: AppDimensions.badgePadding,
      ),
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.primaryGreen,
        borderRadius: BorderRadius.circular(AppDimensions.radiusRound),
      ),
      child: Text(
        label,
        style: AppTextStyles.labelSmall.copyWith(
          color: labelColor ?? AppColors.textOnPrimary,
        ),
      ),
    );
  }

  Widget _buildChip(BuildContext context) {
    final isAction = type == ChipType.action;
    final interactive = onTap != null && !isDisabled;
    final radius = BorderRadius.circular(AppDimensions.radiusRound);
    final duration = MediaQuery.of(context).disableAnimations
        ? Duration.zero
        : AppDimensions.animationFast;

    final Color fill;
    final Color foreground;
    final BorderSide side;

    if (isDisabled) {
      fill = AppColors.divider;
      foreground = AppColors.textTertiary;
      side = const BorderSide(color: AppColors.borderLight);
    } else if (isSelected) {
      fill =
          selectedColor ??
          (isAction ? AppColors.primaryGreen : AppColors.softMint);
      foreground =
          selectedLabelColor ??
          (isAction ? AppColors.textOnPrimary : AppColors.primaryGreen);
      side = const BorderSide(color: AppColors.primaryGreen, width: 1.5);
    } else {
      fill =
          backgroundColor ??
          (isAction ? AppColors.cardBackground : AppColors.surfaceVariant);
      foreground = labelColor ?? AppColors.textPrimary;
      side = borderSide ?? const BorderSide(color: AppColors.borderMedium);
    }

    final showCheck = isSelected && icon == null && avatar == null;

    final content = ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: onTap != null ? 40 : AppDimensions.chipHeight,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.chipHorizontalPadding,
          vertical: AppDimensions.space1,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedSize(
              duration: duration,
              child: showCheck
                  ? Padding(
                      padding: const EdgeInsets.only(
                        right: AppDimensions.space1,
                      ),
                      child: Icon(
                        Icons.check_rounded,
                        size: AppDimensions.iconSmall,
                        color: foreground,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
            if (icon != null) ...[
              Icon(icon, size: AppDimensions.iconSmall, color: foreground),
              const SizedBox(width: AppDimensions.space1),
            ],
            if (avatar != null) ...[
              avatar!,
              const SizedBox(width: AppDimensions.space1),
            ],
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.labelMedium.copyWith(color: foreground),
              ),
            ),
            if (onDeleted != null) ...[
              const SizedBox(width: AppDimensions.space1),
              InkResponse(
                onTap: isDisabled ? null : onDeleted,
                radius: AppDimensions.space4,
                child: Padding(
                  padding: const EdgeInsets.all(AppDimensions.space1),
                  child: Icon(
                    Icons.close_rounded,
                    size: AppDimensions.iconSmall,
                    color: foreground,
                    semanticLabel: 'Remove $label',
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );

    return AnimatedContainer(
      duration: duration,
      decoration: BoxDecoration(
        color: fill,
        borderRadius: radius,
        border: Border.fromBorderSide(side),
      ),
      // The Material sits above the fill color so the ripple stays visible.
      child: Material(
        type: MaterialType.transparency,
        child: Semantics(
          button: onTap != null,
          enabled: !isDisabled,
          selected: isSelected,
          child: InkWell(
            onTap: interactive ? onTap : null,
            borderRadius: radius,
            child: content,
          ),
        ),
      ),
    );
  }
}

class AppChipGroup extends StatelessWidget {
  final List<String> labels;
  final int? selectedIndex;
  final ValueChanged<int>? onSelected;
  final ChipType type;
  final Axis direction;
  final double spacing;
  final double runSpacing;
  final bool singleSelection;
  final List<int>? selectedIndices;
  final ValueChanged<List<int>>? onMultiSelected;

  const AppChipGroup({
    super.key,
    required this.labels,
    this.selectedIndex,
    this.onSelected,
    this.type = ChipType.filter,
    this.direction = Axis.horizontal,
    this.spacing = AppDimensions.space2,
    this.runSpacing = AppDimensions.space2,
    this.singleSelection = true,
    this.selectedIndices,
    this.onMultiSelected,
  });

  @override
  Widget build(BuildContext context) {
    if (direction == Axis.horizontal) {
      return Wrap(
        spacing: spacing,
        runSpacing: runSpacing,
        children: _buildChips(),
      );
    }

    final chips = _buildChips();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < chips.length; i++) ...[
          if (i > 0) SizedBox(height: runSpacing),
          chips[i],
        ],
      ],
    );
  }

  List<Widget> _buildChips() {
    return [
      for (var index = 0; index < labels.length; index++)
        AppChip(
          label: labels[index],
          isSelected: singleSelection
              ? selectedIndex == index
              : (selectedIndices?.contains(index) ?? false),
          type: type,
          onTap: () => _select(index),
        ),
    ];
  }

  void _select(int index) {
    if (singleSelection) {
      onSelected?.call(index);
      return;
    }

    final selected = List<int>.of(selectedIndices ?? <int>[]);
    if (!selected.remove(index)) selected.add(index);
    onMultiSelected?.call(selected);
  }
}

enum ChipType { filter, input, choice, action, badge }
