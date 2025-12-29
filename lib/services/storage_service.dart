import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<bool> saveBool(String key, bool value) async {
    return await _prefs!.setBool(key, value);
  }

  Future<bool> saveString(String key, String value) async {
    return await _prefs!.setString(key, value);
  }

  Future<bool> saveInt(String key, int value) async {
    return await _prefs!.setInt(key, value);
  }

  bool? getBool(String key) {
    return _prefs!.getBool(key);
  }

  String? getString(String key) {
    return _prefs!.getString(key);
  }

  int? getInt(String key) {
    return _prefs!.getInt(key);
  }

  Future<bool> remove(String key) async {
    return await _prefs!.remove(key);
  }

  Future<bool> clear() async {
    return await _prefs!.clear();
  }
}
