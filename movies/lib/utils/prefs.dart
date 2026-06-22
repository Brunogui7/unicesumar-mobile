import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Prefs {
  final SharedPreferences preferences;

  Prefs(this.preferences);

  static const String _themeModeKey = 'theme_mode';
  static const String _lastGenreSearchKey = 'last_genre_search';
  static const String _lastGenreSortKey = 'last_genre_sort';

  void setString(String key, String value) {
    preferences.setString(key, value);
  }

  String? getString(String key) {
    return preferences.getString(key);
  }

  void setInt(String key, int value) {
    preferences.setInt(key, value);
  }

  int? getInt(String key) {
    return preferences.getInt(key);
  }

  void setBool(String key, bool value) {
    preferences.setBool(key, value);
  }

  bool? getBool(String key) {
    return preferences.getBool(key);
  }

  void setDouble(String key, double value) {
    preferences.setDouble(key, value);
  }

  double? getDouble(String key) {
    return preferences.getDouble(key);
  }

  // Tema claro/escuro
  ThemeMode getThemeMode() {
    final savedTheme = preferences.getString(_themeModeKey);

    if (savedTheme == 'light') {
      return ThemeMode.light;
    }

    return ThemeMode.dark;
  }

  Future<void> setThemeMode(ThemeMode themeMode) async {
    final value = themeMode == ThemeMode.light ? 'light' : 'dark';
    await preferences.setString(_themeModeKey, value);
  }

  // Última busca da tela de gêneros
  String getLastGenreSearch() {
    return preferences.getString(_lastGenreSearchKey) ?? '';
  }

  Future<void> setLastGenreSearch(String value) async {
    await preferences.setString(_lastGenreSearchKey, value);
  }

  // Última ordenação da tela de gêneros
  String? getLastGenreSort() {
    return preferences.getString(_lastGenreSortKey);
  }

  Future<void> setLastGenreSort(String value) async {
    await preferences.setString(_lastGenreSortKey, value);
  }
}