import 'package:news_app/models/news_result.dart';

class NewsResponse {
  final String status;
  final int numResults;
  final List<NewsResult> results;

  const NewsResponse({
    required this.status,
    required this.numResults,
    required this.results
  });

  factory NewsResponse.fromJson(Map<String, dynamic> json) {
    return NewsResponse(
      status: json['status'] as String,
      numResults: json['num_results'] as int,
      results: (json['results'] as List)
        .map((item) => NewsResult.fromJson(item as Map<String, dynamic>))
        .toList(),
    );
  }
}