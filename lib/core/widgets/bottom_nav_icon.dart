import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class BottomNavIcon extends StatelessWidget {
  final String iconPath;
  final bool isActive;

  const BottomNavIcon({
    super.key,
    required this.iconPath,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      iconPath,
      width: 18,
      height: 18,
      color: isActive ? Colors.white : AppColors.textSecondary,
    );
  }
}
