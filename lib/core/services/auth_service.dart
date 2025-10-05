import 'package:supabase_flutter/supabase_flutter.dart';
import '../config/api_config.dart';

class AuthService {
  static SupabaseClient get _client => Supabase.instance.client;

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: ApiConfig.supabaseUrl,
      anonKey: ApiConfig.supabaseAnonKey,
    );
  }

  static User? get currentUser => _client.auth.currentUser;

  static bool get isAuthenticated => currentUser != null;

  static Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;

  static Future<AuthResponse> signUp({
    required String email,
    required String password,
    String? name,
  }) async {
    final response = await _client.auth.signUp(
      email: email,
      password: password,
      data: name != null ? {'name': name} : null,
    );

    return response;
  }

  static Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    final response = await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );

    return response;
  }

  static Future<void> signOut() async {
    await _client.auth.signOut();
  }

  static Future<void> resetPassword(String email) async {
    await _client.auth.resetPasswordForEmail(email);
  }

  static Future<UserResponse> updateProfile({
    String? name,
    String? email,
  }) async {
    final updates = <String, dynamic>{};
    
    if (name != null) updates['name'] = name;
    if (email != null) updates['email'] = email;

    final response = await _client.auth.updateUser(
      UserAttributes(data: updates),
    );

    return response;
  }

  // For demo purposes, we'll use mock authentication
  static Future<AuthResponse> mockSignIn({
    required String email,
    required String password,
  }) async {
    // Simulate API delay
    await Future.delayed(const Duration(seconds: 2));

    // Mock validation
    if (email == 'demo@farmplanet.com' && password == 'demo123') {
      final user = User(
        id: 'mock-user-id',
        appMetadata: {},
        userMetadata: {'name': 'Demo User'},
        aud: 'authenticated',
        createdAt: DateTime.now().toIso8601String(),
      );
      
      return AuthResponse(
        user: user,
        session: Session(
          accessToken: 'mock-access-token',
          refreshToken: 'mock-refresh-token',
          expiresIn: 3600,
          tokenType: 'bearer',
          user: user,
        ),
      );
    } else {
      throw AuthException('Invalid email or password');
    }
  }

  static Future<AuthResponse> mockSignUp({
    required String email,
    required String password,
    String? name,
  }) async {
    // Simulate API delay
    await Future.delayed(const Duration(seconds: 2));

    // Mock validation
    if (email.isNotEmpty && password.length >= 6) {
      final user = User(
        id: 'mock-user-id-${DateTime.now().millisecondsSinceEpoch}',
        appMetadata: {},
        userMetadata: {'name': name ?? 'User'},
        aud: 'authenticated',
        createdAt: DateTime.now().toIso8601String(),
      );
      
      return AuthResponse(
        user: user,
        session: Session(
          accessToken: 'mock-access-token',
          refreshToken: 'mock-refresh-token',
          expiresIn: 3600,
          tokenType: 'bearer',
          user: user,
        ),
      );
    } else {
      throw AuthException('Password must be at least 6 characters');
    }
  }
}
