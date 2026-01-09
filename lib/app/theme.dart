import 'package:flutter/material.dart';

class AppTheme {
  static const Color background = Color(0xFF1F2933);
  static const Color card = Color(0xFF455A64);
  static const Color primary = Color(0xFFFFD66B);
  static const Color textPrimary = Colors.white;
  static const Color textMuted = Color(0xFF9FB3C8);

  static ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: background,
    fontFamily: 'Poppins',
    appBarTheme: const AppBarTheme(
      backgroundColor: background,
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.white),
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    ),
  );

  static Color? iconMuted;
}
