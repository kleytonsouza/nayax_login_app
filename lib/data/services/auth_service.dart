import 'package:nayax_login_app/data/models/user_model.dart';

abstract interface class AuthService {
  Future<User> login({required String username, required String password});
  Future<void> logout({required String token});

}
