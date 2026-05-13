import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const _emailKey = 'user_email';
  static const _tokenKey = 'auto_login_token';

  Future<void> saveCredentials(String email, String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_emailKey, email);
    await prefs.setString(_tokenKey, token);
  }

  Future<String?> getEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_emailKey);
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  Future<void> clearCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_emailKey);
    await prefs.remove(_tokenKey);
  }
}
