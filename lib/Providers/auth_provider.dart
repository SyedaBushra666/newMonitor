import 'package:flutter/material.dart';
import 'package:monitor/services/auth_services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  final Map<String, String?> _fieldErrors = {};
  Map<String, String?> get fieldErrors => Map.unmodifiable(_fieldErrors);

  Session? get session => _authService.currentSession;
  User? get user => _authService.currentUser;
  bool get isAuthenticated => session != null;

  void clearErrors() {
    _errorMessage = null;
    _fieldErrors.clear();
    notifyListeners();
  }

  void _setLoading(bool v) {
    _isLoading = v;
    notifyListeners();
  }

  bool _validate(String email, String password) {
    _fieldErrors.clear();

    // basic email checks
    if (email.isEmpty) {
      _fieldErrors['email'] = 'Email is required';
    } else {
      final emailRe = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
      if (!emailRe.hasMatch(email)) {
        _fieldErrors['email'] = 'Enter a valid email';
      }
    }

    // basic password checks
    if (password.isEmpty) {
      _fieldErrors['password'] = 'Password is required';
    } else if (password.length < 6) {
      _fieldErrors['password'] = 'Password must be at least 6 characters';
    }

    if (_fieldErrors.isNotEmpty) {
      notifyListeners();
      return false;
    }
    return true;
  }

  /// Attempts sign in. Returns true on success, false on failure.
  Future<bool> signIn(String email, String password) async {
    clearErrors();
    _setLoading(true);

    try {
      // front-end validation first
      if (!_validate(email, password)) {
        _setLoading(false);
        return false;
      }

      // call the service (which uses Supabase client)
      final res = await _authService.signIn(email, password);

      // success if a session now exists
      if (_authService.currentSession != null) {
        // login successful
        notifyListeners();
        return true;
      }

      // otherwise try to parse error message from response (defensive)
      String? apiMsg;
      try {
        final dynamic d = res as dynamic;
        apiMsg = d.error?.message ?? d['error_description'] ?? d['error'] ?? null;
      } catch (_) {}

      _errorMessage = apiMsg?.toString() ?? 'Login failed. Please check your credentials.';
      return false;
    } catch (e) {
      // catch any unexpected errors
      _errorMessage = e.toString();
      return false;
    } finally {
      _setLoading(false);
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    await _authService.signOut();
    clearErrors();
    notifyListeners();
  }
}
