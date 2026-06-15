import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants.dart';

class ApiClient {
  final String baseUrl;
  final Map<String, String> headers;

  ApiClient({String? token})
      : baseUrl = apiBaseUrl,
        headers = {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        };

  Future<dynamic> get(String path) async {
    final response = await http.get(Uri.parse('$baseUrl$path'), headers: headers);
    return _processResponse(response);
  }

  Future<dynamic> post(String path, Map<String, dynamic> body) async {
    final response = await http.post(Uri.parse('$baseUrl$path'), headers: headers, body: jsonEncode(body));
    return _processResponse(response);
  }

  Future<dynamic> put(String path, Map<String, dynamic> body) async {
    final response = await http.put(Uri.parse('$baseUrl$path'), headers: headers, body: jsonEncode(body));
    return _processResponse(response);
  }

  Future<dynamic> delete(String path) async {
    final response = await http.delete(Uri.parse('$baseUrl$path'), headers: headers);
    return _processResponse(response);
  }

  dynamic _processResponse(http.Response response) {
    final data = response.body.isNotEmpty ? jsonDecode(response.body) : {};
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return data['data'] ?? data;
    }
    throw Exception(data['message'] ?? 'API error: ${response.statusCode}');
  }
}
