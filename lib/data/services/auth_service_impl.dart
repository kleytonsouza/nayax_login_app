import 'package:http/http.dart' as http;
import 'package:nayax_login_app/data/models/user_model.dart';
import 'package:nayax_login_app/data/services/auth_service.dart';

class AuthServiceImpl implements AuthService {
  @override
  Future<User> login({
    required String username,
    required String password,
  }) async {
    var url = Uri.https('https://dummyjson.com/', 'user/login');
    http.Response? response;
    try {
      response = await http.post(
        url,
        body: {'username': username, 'password': password},
      );
    } on Exception catch (e) {
      throw Exception('Failed to login: $e');
    }
    if (response.statusCode != 200) {
      throw Exception('Failed to login: ${response.body}');
    }
    return User.fromJson(response.body as Map<String, dynamic>);
  }

  @override
  Future<User> logout({required String token}) {
    throw UnimplementedError();
  }
}
