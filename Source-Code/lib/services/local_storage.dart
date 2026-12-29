import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_profile.dart';

class LocalStorage {
  const LocalStorage(this._prefs);

  final SharedPreferences _prefs;

  static const String profileKey = 'comparex_profile';
  static const String themeKey = 'comparex_theme';
  static const String savedSchemesKey = 'comparex_saved_schemes';
  static const String checkedDocumentsKey = 'comparex_checked_documents';
  static const String remindersKey = 'comparex_reminders';

  UserProfile? loadProfile() {
    final raw = _prefs.getString(profileKey);
    if (raw == null || raw.isEmpty) return null;
    try {
      return UserProfile.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> saveProfile(UserProfile profile) =>
      _prefs.setString(profileKey, jsonEncode(profile.toJson()));

  ThemeMode loadThemeMode() => switch (_prefs.getString(themeKey)) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        _ => ThemeMode.system,
      };

  Future<void> saveThemeMode(ThemeMode mode) =>
      _prefs.setString(themeKey, mode.name);

  List<String> loadStringList(String key) => _prefs.getStringList(key) ?? <String>[];

  Future<void> saveStringList(String key, List<String> values) =>
      _prefs.setStringList(key, values);
}
