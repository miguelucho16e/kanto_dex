import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryRed = Color(0xFFE63946);
  static const Color secondaryYellow = Color(0xFFFFB703);
  static const Color accentTeal = Color(0xFF2A9D8F);
  static const Color darkSurface = Color(0xFF1D222B);
  static const Color lightText = Color(0xFFF4F6F9);

  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: const Color(0xFF12161D),
      colorScheme: ColorScheme.dark(
        primary: primaryRed,
        secondary: secondaryYellow,
        tertiary: accentTeal,
        surface: darkSurface,
        onSurface: lightText,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: darkSurface,
        foregroundColor: lightText,
        centerTitle: true,
        elevation: 0,
      ),
    );
  }
}