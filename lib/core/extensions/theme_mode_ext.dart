import 'package:flutter/material.dart';

extension ThemeModeExt on ThemeMode {
  String get themeToString {
    return switch (this) {
      ThemeMode.dark =>  'dark',
      ThemeMode.light => 'light',
      _ => 'system'
    }
    ;
  }
}
