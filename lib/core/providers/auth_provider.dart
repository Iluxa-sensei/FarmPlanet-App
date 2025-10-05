import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  User? _user;
  bool _isLoading = false;
  String? _error;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _user != null;

  AuthProvider() {
    _initializeAuth();
  }

  void _initializeAuth() {
    try {
      // Listen to auth state changes
      AuthService.authStateChanges.listen((data) {
        final AuthChangeEvent event = data.event;
        final Session? session = data.session;

        switch (event) {
          case AuthChangeEvent.signedIn:
            _user = session?.user;
            _error = null;
            notifyListeners();
            break;
          case AuthChangeEvent.signedOut:
            _user = null;
            notifyListeners();
            break;
          case AuthChangeEvent.userUpdated:
            _user = session?.user;
            notifyListeners();
            break;
          default:
            break;
        }
      });

      // Check if user is already signed in
      _user = AuthService.currentUser;
    } catch (e) {
      // For demo purposes, ignore Supabase errors
      print('Auth initialization error (ignored for demo): $e');
    }
  }

  Future<bool> signIn(String email, String password) async {
    _setLoading(true);
    _clearError();

    try {
      final response = await AuthService.mockSignIn(
        email: email,
        password: password,
      );

      if (response.user != null) {
        _user = response.user;
        _setLoading(false);
        return true;
      } else {
        _setError('Sign in failed');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  Future<bool> signUp(String email, String password, {String? name}) async {
    _setLoading(true);
    _clearError();

    try {
      final response = await AuthService.mockSignUp(
        email: email,
        password: password,
        name: name,
      );

      if (response.user != null) {
        _user = response.user;
        _setLoading(false);
        return true;
      } else {
        _setError('Sign up failed');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  Future<void> signOut() async {
    _setLoading(true);
    
    try {
      await AuthService.signOut();
      _user = null;
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> resetPassword(String email) async {
    _setLoading(true);
    _clearError();

    try {
      await AuthService.resetPassword(email);
      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  Future<bool> updateProfile({String? name, String? email}) async {
    _setLoading(true);
    _clearError();

    try {
      final response = await AuthService.updateProfile(
        name: name,
        email: email,
      );

      if (response.user != null) {
        _user = response.user;
        _setLoading(false);
        return true;
      } else {
        _setError('Profile update failed');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }

  void clearError() {
    _clearError();
  }
}
