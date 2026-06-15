import 'api_client.dart';

class AuthRepository {
  final ApiClient client;

  AuthRepository({required String? token}) : client = ApiClient(token: token);

  Future<Map<String, dynamic>> login(String email, String password) async {
    return await client.post('/api/auth/login', {'email': email, 'password': password});
  }

  Future<Map<String, dynamic>> register(String name, String email, String password) async {
    return await client.post('/api/auth/register', {'name': name, 'email': email, 'password': password});
  }
}
