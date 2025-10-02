import 'package:news_app/models/metadata.dart';

class NewsMedia {
  final List<NewsMetadata> metadata;

  const NewsMedia({
    required this.metadata
  });

  factory NewsMedia.fromJson(Map<String, dynamic> json) {
    return NewsMedia(
      metadata: (json['media-metadata'] as List)
        .map((item) => NewsMetadata.fromJson(item as Map<String, dynamic>))
        .toList(),
    );
  }
}