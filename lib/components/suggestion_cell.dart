import 'package:flutter/material.dart';
import 'package:news_app/models/colors.dart';
import 'package:news_app/models/suggestion.dart';

class SuggestionCell extends StatelessWidget {
  final Suggestion suggestion;
  final bool isFocused;
  final VoidCallback onTap;

  const SuggestionCell({ 
    super.key,
    required this.suggestion,
    required this.isFocused,
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(
          isFocused ? NewsColors.blue : NewsColors.gray
        )
      ),
      child: Text(
        suggestion.title,
        style: TextStyle(
          fontSize: 12,
          color: isFocused ? NewsColors.white : NewsColors.grayText
        ),
      ),
    );
  }
}