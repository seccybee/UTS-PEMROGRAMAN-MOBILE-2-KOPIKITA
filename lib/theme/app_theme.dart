import 'package:flutter/material.dart';

class AppTheme {
  static const background = Color(0xFFF8F4EE);
  static const ink = Color(0xFF30241E);
  static const coffee = Color(0xFF815338);
  static const muted = Color(0xFF75665E);
  static const border = Color(0xFFEAE0D5);
  static const cream = Color(0xFFFFFCF8);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: coffee,
          brightness: Brightness.light,
        ),
        fontFamily: null,
      );
}
