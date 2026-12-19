import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();
  static const Color primary = Colors.deepPurple;
  static const Color success = Colors.green;
  static ThemeData get light =>
      ThemeData(colorSchemeSeed: primary, useMaterial3: true);
  // Reusable text styles
  static const TextStyle productName = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );
  static const TextStyle cardPrice = TextStyle(
    fontSize: 15,
    color: primary,
    fontWeight: FontWeight.bold,
  );
  static const TextStyle detailsTitle = TextStyle(
    fontSize: 25,
    fontWeight: FontWeight.bold,
  );
  static const TextStyle detailsPrice = TextStyle(
    fontSize: 24,
    color: primary,
    fontWeight: FontWeight.bold,
  );
  static const TextStyle description = TextStyle(
    fontSize: 16,
    color: Colors.grey,
  );
}
