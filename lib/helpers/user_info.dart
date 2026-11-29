import 'package:shared_preferences/shared_preferences.dart';

const String _tokenKey = 'token';
const String _userIdKey = 'userID';
const String _usernameKey = 'username';

/// Menyimpan token dan data pengguna yang sedang login.
class UserInfo {
  final SharedPreferencesAsync _pref = SharedPreferencesAsync();

  Future<void> setToken(String value) => _pref.setString(_tokenKey, value);

  Future<String?> getToken() => _pref.getString(_tokenKey);

  Future<void> setUserID(String value) => _pref.setString(_userIdKey, value);

  Future<String?> getUserID() => _pref.getString(_userIdKey);

  Future<void> setUsername(String value) =>
      _pref.setString(_usernameKey, value);

  Future<String?> getUsername() => _pref.getString(_usernameKey);

  /// Hanya menghapus data login, bukan data lain milik aplikasi.
  Future<void> logout() =>
      _pref.clear(allowList: {_tokenKey, _userIdKey, _usernameKey});
}
