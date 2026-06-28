// utils/constants.dart

import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF4A90D9);
  static const Color primaryLight = Color(0xFFE6F1FB);
  static const Color primaryDark = Color(0xFF1A5FA3);
  static const Color success = Color(0xFF43D98A);
  static const Color error = Color(0xFFE24B4A);
  static const Color warning = Color(0xFFEF9F27);
  static const Color background = Color(0xFFF0F4FF);
  static const Color surface = Colors.white;
  static const Color border = Color(0xFFE0E8F5);
  static const Color textPrimary = Color(0xFF1A2340);
  static const Color textSecondary = Color(0xFF6B7A99);
  static const Color textHint = Color(0xFFADB8CC);
}

class AppLanguages {
  static const List<Map<String, dynamic>> languages = [
    {'name': 'Spanish', 'flag': '🇪🇸', 'color': Color(0xFFE24B4A)},
    {'name': 'French', 'flag': '🇫🇷', 'color': Color(0xFF378ADD)},
    {'name': 'Arabic', 'flag': '🇸🇦', 'color': Color(0xFF1D9E75)},
  ];

  static Color getColor(String language) {
    final lang = languages.firstWhere(
          (l) => l['name'] == language,
      orElse: () => {'color': AppColors.primary},
    );
    return lang['color'] as Color;
  }

  static String getFlag(String language) {
    final lang = languages.firstWhere(
          (l) => l['name'] == language,
      orElse: () => {'flag': '🌍'},
    );
    return lang['flag'] as String;
  }
}