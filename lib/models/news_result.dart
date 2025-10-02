
import 'package:news_app/models/media.dart';

class NewsResult {
  final int id;
  final String url;
  final String publishedDate;
  final String section;
  final String title;
  final List<NewsMedia> media;

  const NewsResult({
    required this.id,
    required this.url,
    required this.publishedDate,
    required this.section,
    required this.title,
    required this.media
  });

  factory NewsResult.fromJson(Map<String, dynamic> json) {
    return NewsResult(
      id: json['id'] as int,
      url: json['url'] as String,
      publishedDate: json['published_date'] as String,
      section: json['section'] as String,
      title: json['title'] as String,
      media: (json['media'] as List)
        .map((item) => NewsMedia.fromJson(item as Map<String, dynamic>))
        .toList()
    );
  }
}