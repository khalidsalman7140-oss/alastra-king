import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class OfflineService {
  static const _messagesKey = 'offline_messages';

  Future<void> saveMessages(List<Map<String, dynamic>> messages) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_messagesKey, jsonEncode(messages));
  }

  Future<List<Map<String, dynamic>>> getMessages() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString(_messagesKey);
    if (value == null) return [];
    return List<Map<String, dynamic>>.from(jsonDecode(value) as List<dynamic>);
  }
}
