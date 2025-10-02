import 'dart:convert';

import 'package:news_app/models/news_response.dart';
import 'package:http/http.dart' as http;

class NewsService {
  final String baseUrl = 'https://api.nytimes.com/svc/mostpopular/v2/emailed/1.json?api-key=bAXLnk1l8znLAG5uPjGuLMylVdr0RbKR';

  Future<NewsResponse> fetchNews() async {
    final response = await http.get(
      Uri.parse(baseUrl)
    );

    if (response.statusCode == 200) {
      return NewsResponse.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    } else {
      throw Exception('Failed to load album');
    }
  }
}