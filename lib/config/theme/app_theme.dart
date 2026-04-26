import 'package:flutter/material.dart';

const Color _primaryColor = Color(0xFF0053cc);
const Color _secondaryColor = Color(0xFF9d9d9c);

class AppTheme {
  ThemeData getTheme() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: _primaryColor, primary: _primaryColor, secondary: _secondaryColor, brightness: Brightness.dark),
      visualDensity: VisualDensity.adaptivePlatformDensity,
      listTileTheme: const ListTileThemeData(iconColor: _primaryColor),
    );
  }
}
