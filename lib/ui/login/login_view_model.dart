import 'package:flutter/widgets.dart';
import 'package:nayax_login_app/data/exceptions/auth_exception.dart';
import 'package:nayax_login_app/data/models/user_model.dart';
import 'package:nayax_login_app/data/repositories/auth_repository.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthRepository _authRepository;

  LoginViewModel(this._authRepository);

  bool isLoading = false;
  String? errorMessage;
  User? user;

  Future<bool> login({
    required String username,
    required String password,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      user = await _authRepository.login(
        username: username,
        password: password,
      );
      return true;
    } on AuthException catch (e) {
      errorMessage = e.message;
      return false;
    } catch (_) {
      errorMessage = 'Não foi possível realizar o login. Tente novamente.';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void logout() async {
    if (user == null) return;

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      await _authRepository.logout(accessToken: user!.accessToken);
      user = null;
      isLoading = false;
      notifyListeners();
    } on AuthException catch (e) {
      errorMessage = e.message;
      isLoading = false;
      notifyListeners();
    }
  }
}
