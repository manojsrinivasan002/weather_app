import 'package:flutter/material.dart';
import 'package:weather_app/themes/dark_mode.dart';
import 'package:weather_app/themes/light_mode.dart';

class ThemeProvider extends ChangeNotifier {
  // initially show light mode

  ThemeData _themeData = lightMode;

  bool get isDarkMode {
    return _themeData == darkMode;
  }

  set themeData(ThemeData themeData) {
    _themeData = themeData;
    notifyListeners();
  }

  ThemeData get themeData {
    return _themeData;
  }

  void toggleTheme() {
    if (_themeData == lightMode) {
      themeData = darkMode;
    } else {
      themeData = lightMode;
    }
  }
}
