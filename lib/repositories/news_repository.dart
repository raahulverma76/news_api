import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';

class NewsRepository {
  final String apiKey = "900f2b7301ec4958b2486f56140859c1";

  // 🔥 1. FULL NEWS for home screen
  Future<List<NewsArticle>> fetchFullNews() async {
    final url = Uri.parse(
        "https://newsapi.org/v2/everything?q=*&sortBy=publishedAt&language=en&apiKey=$apiKey");

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception("Failed to load full news");
    }

    final data = jsonDecode(response.body);
    final List articles = data['articles'];

    return articles.map((e) => NewsArticle.fromJson(e)).toList();
  }

  // 🔥 2. CATEGORY NEWS
  Future<List<NewsArticle>> fetchCategoryNews(String category) async {
    final url = Uri.parse(
        "https://newsapi.org/v2/everything?q=$category&sortBy=publishedAt&language=en&apiKey=$apiKey");

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception("Failed to load category news");
    }

    final data = jsonDecode(response.body);
    final List articles = data['articles'];

    return articles.map((e) => NewsArticle.fromJson(e)).toList();
  }
}
