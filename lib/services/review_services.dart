import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:kost_hunter/models/komen_user.dart';

class ReviewService {
  static const String baseUrl = 'https://learn.smktelkom-mlg.sch.id/kos/api';
  static const String token =
      'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwOi8vbGVhcm4uc21rdGVsa29tLW1sZy5zY2guaWQvYXBpL2xvZ2luIiwiaWF0IjoxNzU5OTgwNDA4LCJleHAiOjE3NTk5ODQwMDgsIm5iZiI6MTc1OTk4MDQwOCwianRpIjoiMWhPRUpqbnRvSnJ3ejVVMiIsInN1YiI6IjEiLCJwcnYiOiIyM2JkNWM4OTQ5ZjYwMGFkYjM5ZTcwMWM0MDA4NzJkYjdhNTk3NmY3IiwiZW1haWwiOiJzb2NpZXR5QGdtYWlsLmNvbSIsIm5hbWUiOiJzb2NpZXR5In0.STs6-HeXFqFMKa6bAvuChNt8EOMhnJI1uuEjecZrsHg';

  static Future<List<KomenUser>> fetchComments(int kostId) async {
    final url = Uri.parse('$baseUrl/review/$kostId');
    final response = await http.get(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final List<dynamic> data = decoded['data']; 

      return data.map((json) => KomenUser.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat komentar (${response.statusCode})');
    }
  }

  static Future<void> addComment(int kostId, String content) async {
    final url = Uri.parse('$baseUrl/review');
    final response = await http.post(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      },
      body: {
        'kost_id': kostId.toString(),
        'content': content,
      },
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('Gagal menambahkan komentar');
    }
  }

  static Future<void> deleteComment(int commentId) async {
    final url = Uri.parse('$baseUrl/review/$commentId');
    final response = await http.delete(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      },
    );

    if (response.statusCode != 200) {
      throw Exception('Gagal menghapus komentar');
    }
  }
}
