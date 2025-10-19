import 'dart:convert';
import 'package:http/http.dart' as http;

class NewsService {
  final String _apiKey = 'YOUR_NEWS_API_KEY'; // Replace with your actual API key
  final String _baseUrl = 'https://newsapi.org/v2';

  Future<List<dynamic>> getTopHeadlines() async {
    final url = '$_baseUrl/top-headlines?country=us&category=business&apiKey=$_apiKey';
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final jsonResponse = json.decode(response.body);
      return jsonResponse['articles'];
    } else {
      throw Exception('Failed to load top headlines');
    }
  }
}
