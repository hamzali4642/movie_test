import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        secondary: AppColors.accentBlue,
        surface: AppColors.background,
        background: AppColors.background,
        error: AppColors.accentPink,
      ),
      textTheme: TextTheme(
        displayLarge: AppFonts.poppinsBold(fontSize: 32),
        displayMedium: AppFonts.poppinsBold(fontSize: 28),
        displaySmall: AppFonts.poppinsBold(fontSize: 24),
        headlineLarge: AppFonts.poppinsSemiBold(fontSize: 22),
        headlineMedium: AppFonts.poppinsSemiBold(fontSize: 20),
        headlineSmall: AppFonts.poppinsSemiBold(fontSize: 18),
        titleLarge: AppFonts.poppinsMedium(fontSize: 16),
        titleMedium: AppFonts.poppinsMedium(fontSize: 14),
        titleSmall: AppFonts.poppinsMedium(fontSize: 12),
        bodyLarge: AppFonts.poppinsRegular(fontSize: 16),
        bodyMedium: AppFonts.poppinsRegular(fontSize: 14),
        bodySmall: AppFonts.poppinsRegular(fontSize: 12),
        labelLarge: AppFonts.poppinsMedium(fontSize: 14),
        labelMedium: AppFonts.poppinsRegular(fontSize: 12),
        labelSmall: AppFonts.poppinsRegular(fontSize: 10),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.primary),
        titleTextStyle: AppFonts.poppinsSemiBold(
          fontSize: 18,
          color: AppColors.primary,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.primary,
        selectedItemColor: Colors.white,
        unselectedItemColor: AppColors.textSecondary,
        selectedLabelStyle: AppFonts.poppinsBold(
          fontSize: 10,
          color: Colors.white,
        ),
        unselectedLabelStyle: AppFonts.poppinsBold(
          fontSize: 10,
          color: AppColors.textSecondary,
        ),
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        elevation: 0,
      ),
    );
  }
}
