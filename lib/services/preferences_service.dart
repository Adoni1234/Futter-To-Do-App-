import 'package:shared_preferences/shared_preferences.dart';


class PreferencesService {
  static const String _keyIsDarkTheme = 'is_dark_theme';
  static const String _keyLanguage = 'language_code';

  /// Idioma por defecto si el usuario todavía no ha guardado ninguno.
  static const String defaultLanguage = 'es';


  Future<bool> getIsDarkTheme() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyIsDarkTheme) ?? false;
  }


  Future<void> saveIsDarkTheme(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsDarkTheme, isDark);
  }

  Future<String> getLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyLanguage) ?? defaultLanguage;
  }


  Future<void> saveLanguage(String languageCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyLanguage, languageCode);
  }


  Future<void> savePreferences({
    required bool isDark,
    required String languageCode,
  }) async {
    await saveIsDarkTheme(isDark);
    await saveLanguage(languageCode);
  }
}
