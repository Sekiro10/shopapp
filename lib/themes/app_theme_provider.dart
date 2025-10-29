import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart' show ChangeNotifierProvider;

final appTheme = ChangeNotifierProvider((ref) => appThemeProvider());


class appThemeProvider extends ChangeNotifier{
  ThemeMode mode = ThemeMode.system;


  void setDarkTheme(){
    mode = ThemeMode.dark;
    notifyListeners();
  }

  void setLightTheme(){
    mode = ThemeMode.light;
    notifyListeners();
  }

  void setSystemTheme(){
    mode = ThemeMode.system;
    notifyListeners();
  }

  void toggleTheme(){
    mode = _onToggleTheme(mode);
    notifyListeners();
  }
}

ThemeMode _onToggleTheme(ThemeMode themeMode){
  switch(themeMode){
    case ThemeMode.light:
      return ThemeMode.dark;
    case ThemeMode.dark:
      return ThemeMode.light;
    case ThemeMode.system:
      return ThemeMode.light;
    default:
      return ThemeMode.system;

  }
}