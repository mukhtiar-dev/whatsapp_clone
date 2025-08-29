import 'package:flutter/material.dart';

class AppColors {
  // 🌿 Primary Theme Colors
  static const primary = Color(0xFF075E54); // WhatsApp green (AppBar, FAB)
  static const accent = Color(0xFF25D366);  // Light green (buttons, highlights)
  static const background = Color(0xFFEDEDED); // Chat background (global)

  // 📝 Text Colors
  static const textDark = Colors.black87; // Normal dark text (names, titles)
  static const textLight = Colors.white;  // Light text (on AppBar, buttons)
  static const textGrey = Colors.grey;    // Secondary text (last seen, time)

  // 🗨️ Chat Bubble Colors
  static const chatSender = Color(0xFFE7FFDB);  // Your sent messages
  static const chatReceiver = Colors.white;     // Friend’s messages

  // 🔔 Status & Icons
  static const online = Color(0xFF25D366); // Online dot, active status
  static const iconGrey = Colors.grey;     // Default icon color (search, menu)

  // ⚠️ Error & Alerts
  static const error = Colors.red;         // Error messages/snackbars
  static const warning = Colors.orange;    // Warnings

  // 🌙 Dark Mode Support (optional future use)
  static const darkBackground = Color(0xFF121B22); // WhatsApp dark mode bg
  static const darkCard = Color(0xFF1F2C34);       // Chat bubbles/cards dark
}
