import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:nayax_login_app/data/exceptions/auth_exception.dart';
import 'package:nayax_login_app/data/models/user_model.dart';

abstract interface class AuthService {
  Future<User> login({required String username, required String password});
  Future<void> logout({required String token});
}

class AuthServiceImpl implements AuthService {
  final String baseUrl;
  final http.Client client;

  AuthServiceImpl({required this.baseUrl, required this.client});

  @override
  Future<User> login({
    required String username,
    required String password,
  }) async {
    http.Response? response;

    try {
      response = await client.post(
        Uri.parse('$baseUrl/user/login'),
        body: jsonEncode({'username': username, 'password': password}),
        headers: {'Content-Type': 'application/json'},
      );
    } on Exception {
      throw AuthException('Sem conexão com a internet. Tente novamente.');
    }

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      return User.fromJson(data);
    }

    if (response.statusCode == 400 || response.statusCode == 401) {
      throw AuthException('Usuário ou senha inválido(s).');
    }

    throw AuthException('Erro no servidor. Tente mais tarde.');
  }

  @override
  Future<void> logout({required String token}) {
    return Future.delayed(const Duration(seconds: 1));
  }
}
