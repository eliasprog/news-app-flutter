class NewsMetadata {
  final String url;
  final String format;

  const NewsMetadata({
    required this.url,
    required this.format
  });

  factory NewsMetadata.fromJson(Map<String, dynamic> json) {
    return NewsMetadata(
      url: json['url'] as String,
      format: json['format'] as String
    );
  }
}