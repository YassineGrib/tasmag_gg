import 'package:flutter/material.dart';
import '../../features/auth/data/auth_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  bool _isAuthenticated = false;
  bool _isFirstRun = true;
  Map<String, dynamic>? _currentUser;

  bool get isAuthenticated => _isAuthenticated;
  bool get isFirstRun => _isFirstRun;
  Map<String, dynamic>? get currentUser => _currentUser;

  Future<void> checkLoginStatus() async {
    final hasUser = await _authService.hasUser();
    _isFirstRun = !hasUser;

    // If we want to persist login session, we'd check shared prefs here.
    // For this passkey app, we might want to require login every time app opens,
    // or persist a token. For simplicity, let's require login on app restart
    // but keep session active while app is running.

    notifyListeners();
  }

  Future<bool> register(String name, String passkey) async {
    try {
      await _authService.registerUser(name, passkey);
      await login(passkey); // Auto login after register
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> login(String passkey) async {
    final user = await _authService.loginUser(passkey);
    if (user != null) {
      _currentUser = user;
      _isAuthenticated = true;
      _isFirstRun = false;
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _isAuthenticated = false;
    _currentUser = null;
    notifyListeners();
  }
}
