import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class EventStorage {
  static const _key = 'upcoming_events';

  static Future<void> saveEvents(List<Map<String, dynamic>> events) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(events);
    await prefs.setString(_key, jsonString);
  }

  static Future<List<Map<String, dynamic>>> loadEvents() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_key);
    if (jsonString == null) return [];
    final List<dynamic> data = jsonDecode(jsonString);
    return data.cast<Map<String, dynamic>>();
  }
}
