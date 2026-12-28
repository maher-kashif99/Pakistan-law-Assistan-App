import 'dart:io';

import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';

/// Only secure remote images are loaded.
bool _isSecureUrl(String? url) {
  return url != null && Uri.tryParse(url)?.scheme == 'https';
}

Widget _fadeIn(
  BuildContext context,
  Widget child,
  int? frame,
  bool wasSynchronouslyLoaded,
) {
  if (wasSynchronouslyLoaded) return child;

  return AnimatedOpacity(
    opacity: frame == null ? 0 : 1,
    duration: AppDimensions.animationMedium,
    child: child,
  );
}

Widget _placeholder(double size, Color bgColor) {
  return Container(
    width: size,
    height: size,
    color: bgColor,
    child: Icon(
      Icons.person_rounded,
      size: size * 0.55,
      color: AppColors.textTertiary,
    ),
  );
}

/// A modern circular avatar with optional online status indicator and gradient border.
class ModernAvatar extends StatelessWidget {
  final String? imageUrl;
  final File? imageFile;
  final double radius;
  final Color? backgroundColor;
  final Widget? child;
  final bool showOnlineStatus;
  final bool isOnline;
  final Color? borderColor;
  final double borderWidth;

  const ModernAvatar({
    super.key,
    this.imageUrl,
    this.imageFile,
    this.radius = AppDimensions.avatarMedium,
    this.backgroundColor,
    this.child,
    this.showOnlineStatus = false,
    this.isOnline = false,
    this.borderColor,
    this.borderWidth = 2,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = backgroundColor ?? AppColors.surfaceVariant;
    final diameter = radius * 2;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: diameter + borderWidth * 2,
          height: diameter + borderWidth * 2,
          // The padding leaves room for the border to show around the image.
          padding: EdgeInsets.all(borderWidth),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: borderColor,
            gradient: borderColor == null ? AppColors.primaryGradient : null,
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryGreen.withValues(alpha: 0.25),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipOval(
            child: ColoredBox(
              color: bgColor,
              child: Center(child: _buildContent(bgColor, diameter)),
            ),
          ),
        ),
        if (showOnlineStatus)
          Positioned(
            right: -borderWidth / 2,
            bottom: -borderWidth / 2,
            child: Semantics(
              label: isOnline ? 'Online' : 'Offline',
              child: Container(
                width: radius * 0.5,
                height: radius * 0.5,
                decoration: BoxDecoration(
                  color: isOnline ? AppColors.success : AppColors.textTertiary,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.white, width: 2),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildContent(Color bgColor, double diameter) {
    final file = imageFile;

    if (file != null) {
      return Image.file(
        file,
        width: diameter,
        height: diameter,
        fit: BoxFit.cover,
        frameBuilder: _fadeIn,
        errorBuilder: (_, __, ___) => _placeholder(diameter, bgColor),
      );
    }
    if (_isSecureUrl(imageUrl)) {
      return Image.network(
        imageUrl!,
        width: diameter,
        height: diameter,
        fit: BoxFit.cover,
        frameBuilder: _fadeIn,
        errorBuilder: (_, __, ___) => _placeholder(diameter, bgColor),
      );
    }
    return child ?? _placeholder(diameter, bgColor);
  }
}

/// A modern rounded avatar (square with rounded corners).
class ModernRoundedAvatar extends StatelessWidget {
  final String? imageUrl;
  final double size;
  final Color? backgroundColor;
  final Widget? child;
  final BorderRadius? borderRadius;

  const ModernRoundedAvatar({
    super.key,
    this.imageUrl,
    this.size = AppDimensions.avatarMedium,
    this.backgroundColor,
    this.child,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = backgroundColor ?? AppColors.surfaceVariant;
    final radius =
        borderRadius ?? BorderRadius.circular(AppDimensions.radiusLarge);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: radius,
        boxShadow: AppDimensions.shadowSmall,
      ),
      child: ClipRRect(borderRadius: radius, child: _buildContent(bgColor)),
    );
  }

  Widget _buildContent(Color bgColor) {
    if (_isSecureUrl(imageUrl)) {
      return Image.network(
        imageUrl!,
        width: size,
        height: size,
        fit: BoxFit.cover,
        frameBuilder: _fadeIn,
        errorBuilder: (_, __, ___) => _placeholder(size, bgColor),
      );
    }
    return child ?? _placeholder(size, bgColor);
  }
}
