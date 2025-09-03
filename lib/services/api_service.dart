import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // غيّر الـ IP لو اتغير عندك
  static const String baseUrl = "http://192.168.1.56:8000/api";

  // GET /api/notes
  static Future<List> getNotes() async {
    final res = await http.get(Uri.parse("$baseUrl/notes"));
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      if (data is List) return data;
      throw Exception("Unexpected response format");
    } else {
      throw Exception("Failed to load notes: ${res.statusCode}");
    }
  }

  // POST /api/notes
  static Future<bool> addNote(String title, String content) async {
    final res = await http.post(
      Uri.parse("$baseUrl/notes"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"title": title, "content": content}),
    );

    // Laravel بيرجع 201 لما الإضافة تنجح
    return res.statusCode == 201;
  }
}
