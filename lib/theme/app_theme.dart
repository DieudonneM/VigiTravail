import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryBlue = Color(0xFF134294);
  static const Color accentGold = Color(0xFFFDD100);
  static const Color backgroundColor = Color(0xFFF8F9FB);
  static const Color cardBorderColor = Color(0xFFF0F2F5);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.light(
        primary: primaryBlue,
        secondary: accentGold,
        surface: Colors.white,
      ),
      scaffoldBackgroundColor: backgroundColor,
      fontFamily: 'GoogleFonts.montserrat', // Note: actual integration might need google_fonts package
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
    );
  }
}
