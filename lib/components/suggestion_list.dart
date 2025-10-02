import 'package:flutter/material.dart';
import 'package:news_app/models/suggestion.dart';
import 'package:news_app/components/suggestion_cell.dart';

class SuggestionList extends StatefulWidget {
  final List<Suggestion> suggestions;

  const SuggestionList({
     super.key,
     required this.suggestions
  });

  @override
  State<SuggestionList> createState() => _SuggestionList();
}

class _SuggestionList extends State<SuggestionList> {
  late int selectIndex;

  @override
  void initState() {
    super.initState();
    selectIndex = 0;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        itemBuilder: (context, index) {
          return SuggestionCell(
            suggestion: widget.suggestions[index],
            isFocused: index == selectIndex,
            onTap: () {
              setState(() {
                selectIndex = index;
              });
            },
          );
        },
        separatorBuilder: (context, index) => SizedBox(width: 8),
        itemCount: widget.suggestions.length,
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.only(left: 16, right: 16),
      ),
    );
  }
}