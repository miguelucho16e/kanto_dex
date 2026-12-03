import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryRed = Color(0xFFE63946);
  static const Color secondaryYellow = Color(0xFFFFB703);
  static const Color accentTeal = Color(0xFF2A9D8F);
  static const Color darkSurface = Color(0xFF1D222B);
  static const Color backgroundDark = Color(0xFF141820);
  static const Color lightText = Color(0xFFF4F6F9);
  static const Color mutedText = Color(0xFFA0A8B8);
  static const Color borderSubtle = Color(0xFF2B3240);

  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: backgroundDark,
      colorScheme: const ColorScheme.dark(
        primary: primaryRed,
        secondary: secondaryYellow,
        tertiary: accentTeal,
        surface: darkSurface,
        onSurface: lightText,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: backgroundDark,
        foregroundColor: lightText,
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
    );
  }
}