// Purpose: Talks to the server (fake replies until the server is ready).
import 'dart:convert';
import 'package:http/http.dart' as http;

/// true = no server needed. Set to false once the backend is running.
const useFakeApi = true;
const baseUrl = 'http://10.0.2.2:8000/api/v1'; // 10.0.2.2 = your PC from the Android emulator

class Api {
  static String? token;

  // Fake mode only: the role chosen at sign-up, by email.
  static final _fakeRoles = <String, Object?>{};

  static Future<Map<String, dynamic>> post(String path, Map<String, dynamic> body) async {
    if (useFakeApi) {
      await Future.delayed(const Duration(milliseconds: 600));
      final email = (body['email'] as String?)?.toLowerCase();
      if (path == '/auth/register') _fakeRoles[email ?? ''] = body['role'];
      return {'access_token': 'fake', 'user': {'role': _fakeRoles[email] ?? 'farmer', 'first_name': 'Jean'}};
    }
    final res = await http
        .post(Uri.parse('$baseUrl$path'),
            headers: {'Content-Type': 'application/json'}, body: jsonEncode(body))
        .timeout(const Duration(seconds: 15));
    final data = jsonDecode(res.body) as Map<String, dynamic>;
    if (res.statusCode >= 400) {
      final error = data['error'];
      throw ApiException((error is Map ? error['message'] : data['message']) ?? 'Something went wrong.');
    }
    return data;
  }
}

class ApiException implements Exception {
  ApiException(this.message);
  final String message;
}
