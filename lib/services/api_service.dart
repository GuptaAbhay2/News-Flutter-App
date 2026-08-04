import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article.dart';

class ApiService {
  static const String _apiKey = 'a29af331172c4cd3bd178c1ae6c58916'; 
  static const String _baseUrl = 'https://newsapi.org/v2';

  Future<List<Article>> fetchNews(String category, int page) async {
    final url = Uri.parse(
        '$_baseUrl/top-headlines?country=us&category=$category&page=$page&pageSize=10&apiKey=$_apiKey');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        List articlesJson = data['articles'];
        
        return articlesJson
            .where((json) => json['title'] != '[Removed]' && json['url'] != null)
            .map((json) => Article.fromJson(json))
            .toList();
      } else {
        throw Exception('Failed to load news');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<List<Article>> searchNews(String query) async {
    final url = Uri.parse(
        '$_baseUrl/everything?q=$query&pageSize=20&apiKey=$_apiKey');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        List articlesJson = data['articles'];

        return articlesJson
            .where((json) => json['title'] != '[Removed]' && json['url'] != null)
            .map((json) => Article.fromJson(json))
            .toList();
      } else {
        throw Exception('Failed to search news');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}