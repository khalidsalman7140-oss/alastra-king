import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl;

  ApiService({required this.baseUrl});

  Future<Map<String, dynamic>> loginByEmail(String email) async {
    final response = await http.post(
      Uri.parse('\$baseUrl/api/clients/login_code/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email}),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    throw Exception('فشل تسجيل الدخول');
  }

  Future<List<dynamic>> fetchAnnouncements() async {
    final response = await http.get(Uri.parse('\$baseUrl/api/announcements/'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body) as List<dynamic>;
    }
    return [];
  }
}
