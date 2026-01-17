import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';

class AppFonts {
  static TextStyle poppins({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? letterSpacing,
    double? height,
  }) {
    return GoogleFonts.poppins(
      fontSize: fontSize,
      fontWeight: fontWeight ?? FontWeight.normal,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  // Predefined text styles
  static TextStyle poppinsRegular({double? fontSize, Color? color}) =>
      poppins(fontSize: fontSize, fontWeight: FontWeight.normal, color: color);

  static TextStyle poppinsMedium({double? fontSize, Color? color}) =>
      poppins(fontSize: fontSize, fontWeight: FontWeight.w500, color: color);

  static TextStyle poppinsSemiBold({double? fontSize, Color? color}) =>
      poppins(fontSize: fontSize, fontWeight: FontWeight.w600, color: color);

  static TextStyle poppinsBold({double? fontSize, Color? color}) =>
      poppins(fontSize: fontSize, fontWeight: FontWeight.w700, color: color);
}
