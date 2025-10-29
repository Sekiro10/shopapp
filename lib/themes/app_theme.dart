import 'package:flutter/material.dart';

class AppTheme {

  static const Color lightBg = Colors.white;
  static const Color darkBg = Color(0xFF0A0E21);

  // Light Theme
  static final light = ThemeData(
    fontFamily: 'Righteous',
    brightness: Brightness.light,
    scaffoldBackgroundColor: lightBg,
    appBarTheme: const AppBarTheme(
      backgroundColor: lightBg,
      foregroundColor: Colors.black,
      elevation: 0,
    ),
    iconTheme:IconThemeData(color: Colors.black),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Colors.black),
      bodyMedium: TextStyle(color: Colors.black87),
      titleLarge: TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.bold,
      ),
    ),
  );


  static final dark = ThemeData(
    fontFamily: 'Righteous',
    brightness: Brightness.dark,
    scaffoldBackgroundColor: darkBg,
    appBarTheme: const AppBarTheme(
      backgroundColor: darkBg,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    iconTheme:IconThemeData(color: Colors.white),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Colors.white),
      bodyMedium: TextStyle(color: Colors.white70),
      titleLarge: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}
