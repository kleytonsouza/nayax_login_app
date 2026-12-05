import 'package:nayax_login_app/data/models/user_model.dart';
import 'package:nayax_login_app/data/services/auth_service.dart';

abstract interface class AuthRepository {
  Future<User> login({required String username, required String password});
  Future<void> logout({required String accessToken});
}

class AuthRepositoryImpl implements AuthRepository {
  final AuthService _authService;

  AuthRepositoryImpl(this._authService);

  @override
  Future<User> login({
    required String username,
    required String password,
  }) async {
    final user = await _authService.login(
      username: username,
      password: password,
    );

    return user;
  }

  @override
  Future<void> logout({required String accessToken}) async {
    final user = await _authService.logout(token: accessToken);
    return user;
  }
}