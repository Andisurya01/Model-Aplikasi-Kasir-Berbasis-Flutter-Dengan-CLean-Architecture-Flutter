// core/storage/local_storage_service.dart
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const _keyToken = 'token';
  static const _keyLoggedIn = 'is_logged_in';
  static const _role = '';

  final SharedPreferences _prefs;

  LocalStorageService(this._prefs);

  // Token
  Future<void> saveToken(String token) async {
    await _prefs.setString(_keyToken, token);
  }

  String? getToken() {
    return _prefs.getString(_keyToken);
  }

  Future<void> clearToken() async {
    await _prefs.remove(_keyToken);
  }

  //role
  Future<void> saveRole(String role) async {
    await _prefs.setString(_role, role);
  }

  String? getRole() {
    return _prefs.getString(_role);
  }

  Future<void> clearRole() async {
    await _prefs.remove(_role);
  }

  // Status login
  Future<void> setLoggedIn(bool value) async {
    await _prefs.setBool(_keyLoggedIn, value);
  }

  bool isLoggedIn() {
    return _prefs.getBool(_keyLoggedIn) ?? false;
  }
}
