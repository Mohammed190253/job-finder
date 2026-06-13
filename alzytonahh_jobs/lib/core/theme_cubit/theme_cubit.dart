import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  static const String prefKey = 'isDarkMode';
  bool isDark;

  ThemeCubit({required this.isDark}) : super(ThemeChanged(isDark ? ThemeMode.dark : ThemeMode.light));

  static Future<ThemeCubit> create() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(prefKey) ?? false;
    return ThemeCubit(isDark: isDark);
  }

  void toggleTheme() async {
    isDark = !isDark;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(prefKey, isDark);
    emit(ThemeChanged(isDark ? ThemeMode.dark : ThemeMode.light));
  }

  void setLight() async {
    isDark = false;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(prefKey, isDark);
    emit( ThemeChanged(ThemeMode.light));
  }

  void setDark() async {
    isDark = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(prefKey, isDark);
    emit( ThemeChanged(ThemeMode.dark));
  }
}
