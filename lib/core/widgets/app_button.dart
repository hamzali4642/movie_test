import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';

enum AppButtonType { primary, secondary, outline, stroke }

enum AppButtonSize { small, medium, large }

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final AppButtonType type;
  final AppButtonSize size;
  final bool isLoading;
  final bool isFullWidth;
  final IconData? icon;
  final EdgeInsetsGeometry? padding;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = AppButtonType.primary,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isFullWidth = true,
    this.icon,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final button = ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: _getButtonStyle(),
      child: _buildChild(),
    );

    if (isFullWidth) {
      return SizedBox(width: double.infinity, child: button);
    }

    return button;
  }

  ButtonStyle _getButtonStyle() {
    Color backgroundColor;
    Color? foregroundColor;
    Color? disabledBackgroundColor;
    BorderSide? side;

    switch (type) {
      case AppButtonType.primary:
        backgroundColor = AppColors.accentBlue;
        foregroundColor = Colors.white;
        disabledBackgroundColor = AppColors.textSecondary;
        break;
      case AppButtonType.secondary:
        backgroundColor = Colors.white;
        foregroundColor = AppColors.primary;
        disabledBackgroundColor = AppColors.textSecondary;
        side = BorderSide(color: AppColors.accentBlue, width: 1);
        break;
      case AppButtonType.outline:
        backgroundColor = Colors.transparent;
        foregroundColor = AppColors.primary;
        disabledBackgroundColor = AppColors.textSecondary;
        side = BorderSide(color: AppColors.divider, width: 1);
        break;
      case AppButtonType.stroke:
        backgroundColor = Colors.transparent;
        foregroundColor = Colors.white;
        disabledBackgroundColor = AppColors.textSecondary;
        side = BorderSide(color: AppColors.accentBlue, width: 1);
        break;
    }

    return ElevatedButton.styleFrom(
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      disabledBackgroundColor: disabledBackgroundColor,
      disabledForegroundColor: Colors.white,
      padding: padding ?? _getPadding(),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: side ?? BorderSide.none,
      ),
      elevation: 0,
    );
  }

  EdgeInsetsGeometry _getPadding() {
    switch (size) {
      case AppButtonSize.small:
        return const EdgeInsets.symmetric(horizontal: 16, vertical: 8);
      case AppButtonSize.medium:
        return const EdgeInsets.symmetric(vertical: 16);
      case AppButtonSize.large:
        return const EdgeInsets.symmetric(horizontal: 24, vertical: 18);
    }
  }

  Widget _buildChild() {
    if (isLoading) {
      return const SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: _getIconSize()),
          const SizedBox(width: 8),
          Text(text, style: _getTextStyle()),
        ],
      );
    }

    return Text(text, style: _getTextStyle());
  }

  TextStyle _getTextStyle() {
    double fontSize;
    switch (size) {
      case AppButtonSize.small:
        fontSize = 14;
        break;
      case AppButtonSize.medium:
        fontSize = 16;
        break;
      case AppButtonSize.large:
        fontSize = 18;
        break;
    }

    return AppFonts.poppinsSemiBold(
      fontSize: fontSize,
      color: type == AppButtonType.secondary || type == AppButtonType.outline
          ? AppColors.primary
          : type == AppButtonType.stroke
          ? Colors.white
          : Colors.white,
    );
  }

  double _getIconSize() {
    switch (size) {
      case AppButtonSize.small:
        return 16;
      case AppButtonSize.medium:
        return 20;
      case AppButtonSize.large:
        return 24;
    }
  }
}
