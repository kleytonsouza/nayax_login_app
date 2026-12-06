import 'package:flutter/foundation.dart';
import 'package:nayax_login_app/data/models/user_model.dart';
import 'package:nayax_login_app/data/repositories/auth_repository.dart';

class HomeViewModel extends ChangeNotifier {
  final AuthRepository _authRepository;
  final User user;

  HomeViewModel({
    required this._authRepository,
    required this.user,
  });

  bool isLoggingOut = false;
  String? errorMessage;

  String get displayName {
    final username = user.username;

    if (username.isEmpty) return 'Usuário';

    return '${username[0].toUpperCase()}'
        '${username.substring(1).toLowerCase()}';
  }

  Future<bool> logout() async {
    if (isLoggingOut) return false;

    isLoggingOut = true;
    errorMessage = null;
    notifyListeners();

    try {
      await _authRepository.logout(accessToken: user.accessToken);
      return true;
    } catch (_) {
      errorMessage = 'Não foi possível sair. Tente novamente.';
      return false;
    } finally {
      isLoggingOut = false;
      notifyListeners();
    }
  }
}