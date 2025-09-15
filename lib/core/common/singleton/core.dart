import 'package:flutter/material.dart';

class Cache {
  Cache._internal();
  static final Cache instance = Cache._internal();

  String? _odinPath;
  final themeModeNotifier = ValueNotifier(ThemeMode.system);

  void setOdinPath(String? path) => _odinPath = path;

  String? get odinPath => _odinPath;

  void setThemeMode(ThemeMode mode) => themeModeNotifier.value = mode;

  void reset() {
    setOdinPath(null);
  }
}
