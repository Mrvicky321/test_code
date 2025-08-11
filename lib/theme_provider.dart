import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ThemeProvider with ChangeNotifier {
  ThemeMode themeMode =ThemeMode.system;


  void toggleTheme() {
    themeMode = themeMode == ThemeMode.dark ? ThemeMode.light:ThemeMode.dark;
    notifyListeners();
  }
}

