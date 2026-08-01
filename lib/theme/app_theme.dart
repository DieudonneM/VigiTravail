import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryBlue = Color(0xFF134294);
  static const Color accentGold = Color(0xFFFDD100);
  static const Color backgroundColor = Color(0xFFF8F9FB);
  static const Color cardBorderColor = Color(0xFFF0F2F5);

  // Spacing tokens
  static const double space8 = 8;
  static const double space12 = 12;
  static const double space16 = 16;
  static const double space24 = 24;
  static const double space32 = 32;
  static const double space40 = 40;

  // Radius tokens
  static const double radius16 = 16;
  static const double radius20 = 20;
  static const double radius24 = 24;
  static const double radius30 = 30;

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.light(
        primary: primaryBlue,
        secondary: accentGold,
        surface: Colors.white,
      ),
      scaffoldBackgroundColor: backgroundColor,
      // The global font is configured in main.dart via GoogleFonts.
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
    );
  }
}
