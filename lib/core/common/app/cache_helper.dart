import 'package:myapp/core/common/singleton/core.dart';
import 'package:myapp/core/extensions/string_ext.dart';
import 'package:myapp/core/extensions/theme_mode_ext.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';

class CacheHelper {
  const CacheHelper(this._prefs);
  final SharedPreferences _prefs;

  static const _odinPathKey = 'odin';
  static const _themeModeKey = 'theme';
  static const _firstTimer = 'first_timer';

  Future<void> cacheIsFirstTimer(bool firstTimer) async {
    await _prefs.setBool(_firstTimer, firstTimer);
  }

  Future<void> cacheOdinPath(String path) async {
    await _prefs.setString(_odinPathKey, path);
    Cache.instance.setOdinPath(path);
  }

  Future<void> cacheThemeMode(ThemeMode mode) async {
    await _prefs.setString(_themeModeKey, mode.themeToString);
    Cache.instance.setThemeMode(mode);
  }

  Future<void> cacheFirstTimer() async {
    await _prefs.setBool(_firstTimer, true);
  }

  String? get odinPath => _prefs.getString(_odinPathKey);

  bool get isFirstTimer => _prefs.getBool(_firstTimer) ?? false;

  ThemeMode get themeMode {
    final mode = _prefs.getString(_themeModeKey);
    final themeMode = mode?.stringToTheme ?? ThemeMode.system;
    Cache.instance.setThemeMode(themeMode);
    return themeMode;
  }

  Future<void> clearCache() async {
    await _prefs.remove(_firstTimer);
    await _prefs.remove(_odinPathKey);
  }
}
