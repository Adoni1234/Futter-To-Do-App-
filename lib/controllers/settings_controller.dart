import 'package:flutter/material.dart';

import '../services/preferences_service.dart';


class SettingsController extends ChangeNotifier {
  final PreferencesService _prefsService = PreferencesService();

  bool _isDarkTheme = false;
  String _languageCode = PreferencesService.defaultLanguage;

  bool get isDarkTheme => _isDarkTheme;
  String get languageCode => _languageCode;
  ThemeMode get themeMode => _isDarkTheme ? ThemeMode.dark : ThemeMode.light;

  Future<void> loadPreferences() async {
    _isDarkTheme = await _prefsService.getIsDarkTheme();
    _languageCode = await _prefsService.getLanguage();
    notifyListeners();
  }


  void setDarkTheme(bool value) {
    _isDarkTheme = value;
    notifyListeners();
  }

  void setLanguage(String code) {
    _languageCode = code;
    notifyListeners();
  }

  Future<void> savePreferences() async {
    await _prefsService.savePreferences(
      isDark: _isDarkTheme,
      languageCode: _languageCode,
    );
  }
}
