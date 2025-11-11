import 'package:flutter/material.dart';

class AppTheme {
  // Light Theme
  static final light = ThemeData(
    brightness: Brightness.light,
    primaryColor: Color(0xFFff5722),
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: AppBarTheme(iconTheme: IconThemeData(color: Colors.black)),
    colorScheme: ColorScheme.fromSeed(
      seedColor: Color(0xFFff5722),
      primary: Color(0xFFff5722),
      brightness: Brightness.light,
      surface: Colors.white,
    ),
    cardColor: Colors.white,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: Color(0xFFff5722),
      unselectedItemColor: Colors.grey,
    ),
  );

  // Dark Theme
  static final dark = ThemeData(
    brightness: Brightness.dark,
    primaryColor: Color(0xFFff5722),
    scaffoldBackgroundColor: Color(0xFF121212),
    appBarTheme: AppBarTheme(iconTheme: IconThemeData(color: Colors.white)),
    colorScheme: ColorScheme.fromSeed(
      seedColor: Color(0xFFff5722),
      primary: Color(0xFFff5722),
      brightness: Brightness.dark,
      surface: Color(0xFF1E1E1E),
    ),
    cardColor: Color(0xFF1E1E1E),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Color(0xFF1E1E1E),
      selectedItemColor: Color(0xFFff5722),
      unselectedItemColor: Colors.grey,
    ),
  );
}
