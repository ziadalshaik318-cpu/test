import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextTheme {
  AppTextTheme._();

  static TextTheme light = TextTheme(
    displayLarge: GoogleFonts.cairo(
      fontSize: 32,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    ),
    headlineMedium: GoogleFonts.cairo(
      fontSize: 24,
      fontWeight: FontWeight.w700,
      color: Colors.black,
    ),
    titleLarge: GoogleFonts.cairo(
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
    bodyLarge: GoogleFonts.cairo(
      fontSize: 16,
      fontWeight: FontWeight.w500,
    ),
    bodyMedium: GoogleFonts.cairo(
      fontSize: 14,
    ),
    labelLarge: GoogleFonts.cairo(
      fontSize: 15,
      fontWeight: FontWeight.bold,
    ),
  );

  static TextTheme dark = light.apply(
    bodyColor: Colors.white,
    displayColor: Colors.white,
  );
}
