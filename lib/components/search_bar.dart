import 'package:flutter/material.dart';
import 'package:news_app/models/colors.dart';

class NewsSearchBar extends StatelessWidget {
  const NewsSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 30, left: 16, right: 16),
      child: TextField(
        decoration: InputDecoration(
          filled: true,
          fillColor: NewsColors.gray,
          contentPadding: EdgeInsets.all(12),
          hintText: "Search",
          prefixIcon: Icon(Icons.search),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none
          )
        ),
      ),
    );
  }
}