import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeService extends GetxService {
  static ThemeService get to => Get.find();

  ThemeService(this._prefs);

  static const _key = 'is_dark';
  final SharedPreferences _prefs;

  ThemeMode get mode => (_prefs.getBool(_key) ?? true) ? ThemeMode.dark : ThemeMode.light;

  Future<void> toggle() async {
    final dark = mode != ThemeMode.dark;
    await _prefs.setBool(_key, dark);
    Get.changeThemeMode(mode);
  }
}
