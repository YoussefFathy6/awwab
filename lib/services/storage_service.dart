import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

/// غلاف بسيط حول GetStorage لكل الإعدادات المحلية.
class StorageService extends GetxService {
  static final GetStorage _box = GetStorage();

  T? read<T>(String key) => _box.read<T>(key);
  Future<void> write(String key, dynamic value) => _box.write(key, value);

  static ThemeMode readThemeMode() {
    switch (_box.read<String>('themeMode')) {
      case 'dark':
        return ThemeMode.dark;
      case 'light':
        return ThemeMode.light;
      default:
        return ThemeMode.system;
    }
  }
}
