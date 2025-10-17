import 'package:flutter/material.dart';

class BklynColors {
  static const beige = Color(0xFFC69C6D);
  static const green = Color(0xFF1B4D3E);
  static const red = Color(0xFFC1272D);
  static const background = Color(0xFF010101);
  static const white = Color(0xFFFFFFFF);
  static const grey = Color(0xFF666666);
}

class BklynTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      primaryColor: BklynColors.beige,
      scaffoldBackgroundColor: BklynColors.background,
      appBarTheme: AppBarTheme(
        backgroundColor: BklynColors.background,
        elevation: 0,
        iconTheme: IconThemeData(color: BklynColors.white),
      ),
      textTheme: TextTheme(
        headlineLarge: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: BklynColors.white
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          color: BklynColors.white
        )
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: BklynColors.grey.withValues(alpha: 0.15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: BklynColors.beige)
          ),
      )
    );
  }
}
