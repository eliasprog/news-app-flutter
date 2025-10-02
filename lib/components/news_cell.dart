import 'package:flutter/material.dart';
import 'package:news_app/models/colors.dart';
import 'package:news_app/models/news_result.dart';

class NewsCell extends StatelessWidget {
  final NewsResult result;

  const NewsCell({
    super.key,
    required this.result
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Container(
            color: NewsColors.gray,
            child: result.media.isNotEmpty && result.media.first.metadata.isNotEmpty
                ? Image.network(
                    result.media.first.metadata.first.url,
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  )
                : SizedBox(
                    width: 100,
                    height: 100,
                  ),
          ),
        ),
        Expanded(
          child: Column(
            spacing: 5,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                result.section,
                maxLines: 1,
                style: TextStyle(
                  fontSize: 12,
                  color: NewsColors.grayText
                ),
              ),
              Text(
                result.title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: NewsColors.blackText
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                result.publishedDate,
                maxLines: 1,
                style: TextStyle(
                  fontSize: 12,
                  color: NewsColors.grayText
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
