import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const _isLoggedKey = 'isLogged';

  Future<bool> login(String user, String pass) async {
    if (user == 'iptdevs' && pass == '123456') {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_isLoggedKey, true);
      return true;
    }
    return false;
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedKey) ?? false;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
