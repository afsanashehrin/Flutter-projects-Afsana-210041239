import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/story_model.dart';
import '../models/comment_model.dart';

class HackerNewsApi {
  static const String baseUrl = 'https://hacker-news.firebaseio.com/v0';

  Future<List<int>> fetchStoryIds(String category) async {
    final response = await http.get(Uri.parse('$baseUrl/$category.json'));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.cast<int>();
    } else {
      throw Exception('Failed to load story ids');
    }
  }

  Future<StoryModel> fetchStory(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/item/$id.json'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return StoryModel.fromJson(data);
    } else {
      throw Exception('Failed to load story');
    }
  }

  Future<Map<String, dynamic>> fetchComment(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/item/$id.json'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load comment');
    }
  }
}
