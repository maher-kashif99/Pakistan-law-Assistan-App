import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';

class AppInputField extends StatefulWidget {
  final String? label;
  final String? hint;
  final String? helperText;
  final String? errorText;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool obscureText;
  final bool readOnly;
  final bool enabled;
  final bool autofocus;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final VoidCallback? onSuffixTap;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final FormFieldValidator<String>? validator;
  final List<TextInputFormatter>? inputFormatters;
  final FocusNode? focusNode;
  final ValueChanged<String>? onFieldSubmitted;
  final TextCapitalization textCapitalization;
  final AutovalidateMode autovalidateMode;
  final Iterable<String>? autofillHints;

  const AppInputField({
    super.key,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.controller,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
    this.readOnly = false,
    this.enabled = true,
    this.autofocus = false,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.prefixIcon,
    this.suffixIcon,
    this.onSuffixTap,
    this.onChanged,
    this.onTap,
    this.validator,
    this.inputFormatters,
    this.focusNode,
    this.onFieldSubmitted,
    this.textCapitalization = TextCapitalization.none,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    this.autofillHints,
  });

  @override
  State<AppInputField> createState() => _AppInputFieldState();
}

class _AppInputFieldState extends State<AppInputField> {
  bool _hidden = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isPassword = widget.obscureText;
    final isEmail = widget.keyboardType == TextInputType.emailAddress;
    final isMultiline = (widget.maxLines ?? 2) > 1;

    final iconColor = WidgetStateColor.resolveWith((states) {
      if (states.contains(WidgetState.error)) return AppColors.error;
      if (states.contains(WidgetState.focused)) return AppColors.primaryGreen;
      return AppColors.textTertiary;
    });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Text(widget.label!, style: theme.textTheme.labelLarge),
          const SizedBox(height: AppDimensions.space2),
        ],
        TextFormField(
          controller: widget.controller,
          focusNode: widget.focusNode,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          obscureText: isPassword && _hidden,
          enableSuggestions: !isPassword,
          autocorrect: !isPassword && !isEmail,
          autofillHints:
              widget.autofillHints ??
              (isEmail ? const [AutofillHints.email] : const <String>[]),
          readOnly: widget.readOnly,
          enabled: widget.enabled,
          autofocus: widget.autofocus,
          maxLines: isPassword ? 1 : widget.maxLines,
          minLines: widget.minLines,
          maxLength: widget.maxLength,
          onChanged: widget.onChanged,
          onTap: widget.onTap,
          onFieldSubmitted: widget.onFieldSubmitted,
          validator: widget.validator,
          inputFormatters: widget.inputFormatters,
          textCapitalization: widget.textCapitalization,
          autovalidateMode: widget.autovalidateMode,
          style:
              theme.textTheme.bodyLarge?.copyWith(
                color: AppColors.textPrimary,
              ) ??
              const TextStyle(color: AppColors.textPrimary),
          cursorColor: AppColors.primaryGreen,
          decoration: InputDecoration(
            hintText: widget.hint,
            helperText: widget.helperText,
            errorText: widget.errorText,
            errorMaxLines: 2,
            // The counter is only useful on multiline fields with a limit.
            counterText: isMultiline && widget.maxLength != null ? null : '',
            prefixIcon: widget.prefixIcon == null
                ? null
                : IconTheme.merge(
                    data: const IconThemeData(size: AppDimensions.iconMedium),
                    child: widget.prefixIcon!,
                  ),
            prefixIconColor: iconColor,
            suffixIcon: _buildSuffixIcon(),
            suffixIconColor: iconColor,
            filled: true,
            fillColor: widget.enabled
                ? AppColors.cardBackground
                : AppColors.surfaceVariant,
            contentPadding: const EdgeInsets.all(AppDimensions.space4),
            enabledBorder: _border(AppColors.borderInput),
            focusedBorder: _border(AppColors.primaryGreen, 1.5),
            errorBorder: _border(AppColors.error),
            focusedErrorBorder: _border(AppColors.error, 1.5),
            disabledBorder: _border(AppColors.divider),
            hintStyle: theme.textTheme.bodyMedium?.copyWith(
              color: AppColors.textHint,
            ),
            helperStyle: theme.textTheme.bodySmall?.copyWith(
              color: AppColors.textTertiary,
            ),
            errorStyle: theme.textTheme.bodySmall?.copyWith(
              color: AppColors.error,
            ),
          ),
        ),
      ],
    );
  }

  OutlineInputBorder _border(Color color, [double width = 1]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  Widget? _buildSuffixIcon() {
    if (widget.obscureText) {
      return IconButton(
        tooltip: _hidden ? 'Show password' : 'Hide password',
        onPressed: () => setState(() => _hidden = !_hidden),
        icon: AnimatedSwitcher(
          duration: AppDimensions.animationFast,
          transitionBuilder: (child, animation) =>
              ScaleTransition(scale: animation, child: child),
          child: Icon(
            _hidden ? Icons.visibility_off_rounded : Icons.visibility_rounded,
            key: ValueKey(_hidden),
            size: AppDimensions.iconMedium,
          ),
        ),
      );
    }

    final suffix = widget.suffixIcon;
    if (suffix == null || widget.onSuffixTap == null) return suffix;

    return IconButton(onPressed: widget.onSuffixTap, icon: suffix);
  }
}

class AppPasswordField extends StatelessWidget {
  final String? label;
  final String? hint;
  final String? helperText;
  final String? errorText;
  final TextEditingController? controller;
  final TextInputAction? textInputAction;
  final bool readOnly;
  final bool enabled;
  final bool autofocus;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final FocusNode? focusNode;
  final ValueChanged<String>? onFieldSubmitted;
  final AutovalidateMode autovalidateMode;

  const AppPasswordField({
    super.key,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.controller,
    this.textInputAction,
    this.readOnly = false,
    this.enabled = true,
    this.autofocus = false,
    this.onChanged,
    this.validator,
    this.focusNode,
    this.onFieldSubmitted,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
  });

  @override
  Widget build(BuildContext context) {
    return AppInputField(
      label: label,
      hint: hint,
      helperText: helperText,
      errorText: errorText,
      controller: controller,
      textInputAction: textInputAction,
      obscureText: true,
      readOnly: readOnly,
      enabled: enabled,
      autofocus: autofocus,
      onChanged: onChanged,
      validator: validator,
      focusNode: focusNode,
      onFieldSubmitted: onFieldSubmitted,
      autovalidateMode: autovalidateMode,
      prefixIcon: const Icon(Icons.lock_outline_rounded),
    );
  }
}

class AppTextArea extends StatelessWidget {
  final String? label;
  final String? hint;
  final String? helperText;
  final String? errorText;
  final TextEditingController? controller;
  final int maxLines;
  final int minLines;
  final int? maxLength;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final bool enabled;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;

  const AppTextArea({
    super.key,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.controller,
    this.maxLines = 5,
    this.minLines = 3,
    this.maxLength,
    this.onChanged,
    this.validator,
    this.enabled = true,
    this.focusNode,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.sentences,
  });

  @override
  Widget build(BuildContext context) {
    return AppInputField(
      label: label,
      hint: hint,
      helperText: helperText,
      errorText: errorText,
      controller: controller,
      maxLines: maxLines,
      minLines: minLines,
      maxLength: maxLength,
      onChanged: onChanged,
      validator: validator,
      enabled: enabled,
      focusNode: focusNode,
      textInputAction: textInputAction,
      textCapitalization: textCapitalization,
      autovalidateMode: AutovalidateMode.disabled,
    );
  }
}
