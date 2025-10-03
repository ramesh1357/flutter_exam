import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiRepository {
  final String baseUrl = 'http://65.21.176.38:8000/api/method/';
  final String token = 'b9ea5b793366ceb:31a3d2d69b4413f';

  Future<Map<String, dynamic>> login(String email, String password) async {
    final uri = Uri.parse('${baseUrl}nuevosol.gate_api.getUsers');
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'token $token',
      'Cookie': 'sid=Guest',
    };
    final body = jsonEncode({'usr': email, 'pwd': password});

    try {
      final response = await http.post(uri, headers: headers, body: body);
      if (response.statusCode >= 200 && response.statusCode < 300) {
        final data = jsonDecode(response.body);
        return {'success': true, 'data': data};
      } else {
        return {
          'success': false,
          'error': 'Server error: ${response.statusCode}',
        };
      }
    } catch (e) {
      return {'success': false, 'error': e.toString()};
    }
  }
}
