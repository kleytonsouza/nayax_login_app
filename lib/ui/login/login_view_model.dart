import 'package:flutter/widgets.dart';
import 'package:nayax_login_app/data/exceptions/auth_exception.dart';
import 'package:nayax_login_app/data/models/user_model.dart';
import 'package:nayax_login_app/data/repositories/auth_repository.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthRepository _authRepository;

  LoginViewModel(this._authRepository);

  bool isLoading = false;
  String? errorMessage;
  Future<User?> login({
    required String username,
    required String password,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      return await _authRepository.login(
        username: username,
        password: password,
      );
    } on AuthException catch (e) {
      errorMessage = e.message;
      return null;
    } catch (_) {
      errorMessage = 'Não foi possível realizar o login. Tente novamente.';
      return null;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
