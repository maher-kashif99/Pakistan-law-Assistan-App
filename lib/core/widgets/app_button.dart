import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';
import '../constants/app_text_styles.dart';

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isFullWidth;
  final ButtonStyle? style;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final ButtonType type;
  final ButtonSize size;
  final Color? color;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isFullWidth = true,
    this.style,
    this.leadingIcon,
    this.trailingIcon,
    this.type = ButtonType.primary,
    this.size = ButtonSize.large,
    this.color,
  });

  factory AppButton.primary({
    Key? key,
    required String text,
    VoidCallback? onPressed,
    bool isLoading = false,
    bool isFullWidth = true,
    Widget? leadingIcon,
    Widget? trailingIcon,
    ButtonSize size = ButtonSize.large,
    Color? color,
  }) {
    return AppButton(
      key: key,
      text: text,
      onPressed: onPressed,
      isLoading: isLoading,
      isFullWidth: isFullWidth,
      leadingIcon: leadingIcon,
      trailingIcon: trailingIcon,
      type: ButtonType.primary,
      size: size,
      color: color,
    );
  }

  factory AppButton.secondary({
    Key? key,
    required String text,
    VoidCallback? onPressed,
    bool isLoading = false,
    bool isFullWidth = true,
    Widget? leadingIcon,
    Widget? trailingIcon,
    ButtonSize size = ButtonSize.large,
    Color? color,
  }) {
    return AppButton(
      key: key,
      text: text,
      onPressed: onPressed,
      isLoading: isLoading,
      isFullWidth: isFullWidth,
      leadingIcon: leadingIcon,
      trailingIcon: trailingIcon,
      type: ButtonType.secondary,
      size: size,
      color: color,
    );
  }

  factory AppButton.outline({
    Key? key,
    required String text,
    VoidCallback? onPressed,
    bool isLoading = false,
    bool isFullWidth = true,
    Widget? leadingIcon,
    Widget? trailingIcon,
    ButtonSize size = ButtonSize.large,
    Color? color,
  }) {
    return AppButton(
      key: key,
      text: text,
      onPressed: onPressed,
      isLoading: isLoading,
      isFullWidth: isFullWidth,
      leadingIcon: leadingIcon,
      trailingIcon: trailingIcon,
      type: ButtonType.outline,
      size: size,
      color: color,
    );
  }

  factory AppButton.text({
    Key? key,
    required String text,
    VoidCallback? onPressed,
    bool isLoading = false,
    bool isFullWidth = false,
    Widget? leadingIcon,
    Widget? trailingIcon,
    ButtonSize size = ButtonSize.medium,
    Color? color,
  }) {
    return AppButton(
      key: key,
      text: text,
      onPressed: onPressed,
      isLoading: isLoading,
      isFullWidth: isFullWidth,
      leadingIcon: leadingIcon,
      trailingIcon: trailingIcon,
      type: ButtonType.text,
      size: size,
      color: color,
    );
  }

  factory AppButton.destructive({
    Key? key,
    required String text,
    VoidCallback? onPressed,
    bool isLoading = false,
    bool isFullWidth = true,
    Widget? leadingIcon,
    Widget? trailingIcon,
    ButtonSize size = ButtonSize.large,
  }) {
    return AppButton(
      key: key,
      text: text,
      onPressed: onPressed,
      isLoading: isLoading,
      isFullWidth: isFullWidth,
      leadingIcon: leadingIcon,
      trailingIcon: trailingIcon,
      type: ButtonType.destructive,
      size: size,
    );
  }

  @override
  Widget build(BuildContext context) {
    final buttonStyle = style ?? _buildStyle(context);
    // A no-op keeps the enabled colors while loading and ignores taps.
    final VoidCallback? action = isLoading ? () {} : onPressed;
    final child = AnimatedSwitcher(
      duration: AppDimensions.animationFast,
      child: isLoading ? _buildSpinner(context) : _buildLabel(),
    );

    final button = switch (type) {
      ButtonType.primary || ButtonType.destructive => FilledButton(
        onPressed: action,
        style: buttonStyle,
        child: child,
      ),
      ButtonType.secondary => FilledButton.tonal(
        onPressed: action,
        style: buttonStyle,
        child: child,
      ),
      ButtonType.outline => OutlinedButton(
        onPressed: action,
        style: buttonStyle,
        child: child,
      ),
      ButtonType.text => TextButton(
        onPressed: action,
        style: buttonStyle,
        child: child,
      ),
    };

    final sized = isFullWidth
        ? SizedBox(width: double.infinity, child: button)
        : button;

    return _PressScale(enabled: onPressed != null && !isLoading, child: sized);
  }

  Widget _buildSpinner(BuildContext context) {
    final spinnerColor = switch (type) {
      ButtonType.primary || ButtonType.destructive => AppColors.textOnPrimary,
      ButtonType.secondary =>
        color ?? Theme.of(context).colorScheme.onSecondaryContainer,
      ButtonType.outline || ButtonType.text => color ?? AppColors.primaryGreen,
    };

    return SizedBox(
      key: const ValueKey('spinner'),
      width: _iconSize,
      height: _iconSize,
      child: CircularProgressIndicator(
        strokeWidth: 2,
        color: spinnerColor,
        semanticsLabel: 'Loading',
      ),
    );
  }

  // The label has no style of its own so it follows the button foreground color.
  Widget _buildLabel() {
    return Row(
      key: const ValueKey('label'),
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (leadingIcon != null) ...[
          leadingIcon!,
          const SizedBox(width: AppDimensions.space2),
        ],
        Flexible(
          child: Text(text, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
        if (trailingIcon != null) ...[
          const SizedBox(width: AppDimensions.space2),
          trailingIcon!,
        ],
      ],
    );
  }

  ButtonStyle _buildStyle(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final minimumSize = Size(0, _height);
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
    );
    final mainColor = color ?? AppColors.primaryGreen;

    return switch (type) {
      ButtonType.primary || ButtonType.destructive => FilledButton.styleFrom(
        backgroundColor:
            color ??
            (type == ButtonType.destructive
                ? AppColors.error
                : AppColors.primaryGreen),
        foregroundColor: AppColors.textOnPrimary,
        minimumSize: minimumSize,
        padding: _padding,
        shape: shape,
        textStyle: _textStyle,
        elevation: 0,
      ),
      ButtonType.secondary => FilledButton.styleFrom(
        backgroundColor:
            color?.withValues(alpha: 0.12) ?? scheme.secondaryContainer,
        foregroundColor: color ?? scheme.onSecondaryContainer,
        minimumSize: minimumSize,
        padding: _padding,
        shape: shape,
        textStyle: _textStyle,
        elevation: 0,
      ),
      ButtonType.outline => OutlinedButton.styleFrom(
        foregroundColor: mainColor,
        backgroundColor: Colors.transparent,
        minimumSize: minimumSize,
        padding: _padding,
        side: BorderSide(color: color ?? AppColors.borderInput, width: 1.5),
        shape: shape,
        textStyle: _textStyle,
      ),
      ButtonType.text => TextButton.styleFrom(
        foregroundColor: mainColor,
        minimumSize: minimumSize,
        padding: _padding,
        shape: shape,
        textStyle: _textStyle,
      ),
    };
  }

  double get _iconSize => switch (size) {
    ButtonSize.small => 16,
    ButtonSize.medium => 20,
    ButtonSize.large => 22,
    ButtonSize.xLarge => 24,
  };

  TextStyle get _textStyle => switch (size) {
    ButtonSize.small => AppTextStyles.buttonSmall,
    ButtonSize.medium => AppTextStyles.buttonMedium,
    ButtonSize.large => AppTextStyles.buttonLarge,
    ButtonSize.xLarge => AppTextStyles.buttonLarge.copyWith(fontSize: 18),
  };

  double get _height => switch (size) {
    ButtonSize.small => AppDimensions.buttonHeightSmall,
    ButtonSize.medium => AppDimensions.buttonHeightMedium,
    ButtonSize.large => AppDimensions.buttonHeightLarge,
    ButtonSize.xLarge => AppDimensions.buttonHeightXLarge,
  };

  EdgeInsetsGeometry get _padding => switch (size) {
    ButtonSize.small => const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    ButtonSize.medium => const EdgeInsets.symmetric(
      horizontal: 16,
      vertical: 10,
    ),
    ButtonSize.large => const EdgeInsets.symmetric(
      horizontal: 24,
      vertical: 14,
    ),
    ButtonSize.xLarge => const EdgeInsets.symmetric(
      horizontal: 32,
      vertical: 16,
    ),
  };
}

/// Shrinks its child slightly while it is pressed.
class _PressScale extends StatefulWidget {
  const _PressScale({required this.enabled, required this.child});

  final bool enabled;
  final Widget child;

  @override
  State<_PressScale> createState() => _PressScaleState();
}

class _PressScaleState extends State<_PressScale> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value) setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final animate = !MediaQuery.of(context).disableAnimations;

    return Listener(
      onPointerDown: (_) => _setPressed(true),
      onPointerUp: (_) => _setPressed(false),
      onPointerCancel: (_) => _setPressed(false),
      child: AnimatedScale(
        scale: animate && widget.enabled && _pressed ? 0.97 : 1,
        duration: AppDimensions.animationFast,
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}

enum ButtonType { primary, secondary, outline, text, destructive }

enum ButtonSize { small, medium, large, xLarge }
