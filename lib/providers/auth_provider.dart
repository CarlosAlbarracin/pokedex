import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  static const _sessionKey = 'isLoggedIn';

  bool _isAuthenticated = false;

  bool get isAuthenticated => _isAuthenticated;

  /// Carga la sesión guardada al iniciar la app
  Future<void> loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    _isAuthenticated = prefs.getBool(_sessionKey) ?? false;
    notifyListeners();
  }

  /// Login con credenciales fijas
  /// Retorna true si el login es correcto
  Future<bool> login(String user, String pass) async {
    if (user == 'iptdevs' && pass == '123456') {
      _isAuthenticated = true;

      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_sessionKey, true);

      notifyListeners();
      return true;
    }
    return false;
  }

  /// Cierra sesión y elimina persistencia
  Future<void> logout() async {
    _isAuthenticated = false;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);

    notifyListeners();
  }
}
