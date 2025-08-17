import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/auth_service.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});


final authStateProvider = StateNotifierProvider<AuthNotifier, bool>((ref) {
  return AuthNotifier(ref.read(authServiceProvider));
});

class AuthNotifier extends StateNotifier<bool> {
  final AuthService _authService;

  AuthNotifier(this._authService) : super(false) {
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    final loggedIn = await _authService.isLoggedIn();
    state = loggedIn;
  }

  /// Only set state on success. Let errors bubble up.
  Future<void> login(String username, String password) async {
    await _authService.login(username, password); // throws on error
    state = true;
  }

  Future<void> signUp(String username, String password) async {
    await _authService.signUp(username, password); // throws on error
    state = true;
  }

  Future<void> logout() async {
    await _authService.logout();
    state = false;
  }
}
