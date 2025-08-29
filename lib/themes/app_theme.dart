import 'package:flutter/material.dart';

class AppTheme {
  // 🌞 LIGHT THEME
  static ThemeData lightTheme = ThemeData(
      brightness: Brightness.light,
      // 👉 App ka main brand color (WhatsApp: Green)
      primaryColor: Colors.green,
      // 👉 Background jo har screen pe hota hai
      scaffoldBackgroundColor: Colors.white,
      // 👉 Cards, dialogs, etc. ka background
      backgroundColor: Colors.grey[200],
      // 👉 AppBar colors
      appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white, foregroundColor: Colors.black),
      // 👉 Text ka color (normal, medium, heading)
      textTheme: const TextTheme(
          headlineLarge: TextStyle(
              fontSize: 26,
              color: Color(0xff25D366),
              fontWeight: FontWeight.bold),
          bodyLarge: TextStyle(color: Colors.black),
          bodyMedium: TextStyle(color: Colors.black87),
          titleLarge: TextStyle(color: Colors.green)),
      // 👉 Icons ka color
      iconTheme: const IconThemeData(color: Colors.green));

  //Dark Theme
  static ThemeData darkTheme = ThemeData(
      brightness: Brightness.dark,
      // 👉 Brand color same (Green)
      primaryColor: Colors.green,
      // 👉 Dark background
      scaffoldBackgroundColor: Colors.black,
      // 👉 Card/dialog background
      backgroundColor: Colors.grey[900],
      // 👉 AppBar setup
      appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black, foregroundColor: Colors.white),
      // 👉 Text setup
      textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          bodyLarge: TextStyle(
            color: Colors.white,
          ),
          bodyMedium: TextStyle(color: Colors.white70),
          titleLarge: TextStyle(color: Colors.green)),
      // 👉 Icons setup
      iconTheme: const IconThemeData(color: Colors.white));
}
