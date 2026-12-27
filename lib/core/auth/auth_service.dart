import 'package:supabase_flutter/supabase_flutter.dart';

/// Authentification Supabase par e-mail ou téléphone.
class AuthService {
  AuthService({SupabaseClient? client})
      : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;

  Future<AuthResponse> register({
    required String email,
    required String password,
    required String phone,
  }) {
    return _client.auth.signUp(
      email: email.trim(),
      password: password,
      phone: phone.trim(),
    );
  }

  Future<AuthResponse> signIn({
    required String identifier,
    required String password,
  }) {
    final value = identifier.trim();
    if (value.contains('@')) {
      return _client.auth.signInWithPassword(
        email: value,
        password: password,
      );
    }
    return _client.auth.signInWithPassword(
      phone: value,
      password: password,
    );
  }

  Future<AuthResponse> verifyEmail({
    required String email,
    required String token,
  }) {
    return _client.auth.verifyOTP(
      email: email.trim(),
      token: token.trim(),
      type: OtpType.email,
    );
  }

  Future<AuthResponse> verifyPhone({
    required String phone,
    required String token,
  }) {
    return _client.auth.verifyOTP(
      phone: phone.trim(),
      token: token.trim(),
      type: OtpType.sms,
    );
  }

  Future<void> signOut() => _client.auth.signOut();

  User? get currentUser => _client.auth.currentUser;

  Stream<AuthState> get authStateChanges =>
      _client.auth.onAuthStateChange;
}
