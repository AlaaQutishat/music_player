import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFF0A0E21);
  static const Color cardBackground = Color(0xFF1D1E33);
  static const Color primary = Color(0xFFEB1555);
  static const Color accent = Color(0xFF11B719);
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF9D50BB), Color(0xFF6E48AA)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF2C3E50), Color(0xFF000000)], // Placeholder dark gradient
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const Color white = Colors.white;
  static const Color grey = Colors.grey;
  static const Color transparent = Colors.transparent;
}
