import 'package:flutter/material.dart';
import 'package:news_app/models/colors.dart';
import 'package:news_app/components/app_bar.dart';
import 'package:news_app/components/search_bar.dart';
import 'package:news_app/components/suggestion_list.dart';
import 'package:news_app/components/news_list.dart';
import 'package:news_app/models/suggestion.dart';
import 'package:news_app/service/service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(),
      backgroundColor: NewsColors.white,
      body: Column(
        children: [
          NewsSearchBar(),
          SizedBox(height: 20),
          SuggestionList(suggestions: Suggestion.getSuggestions()),
          SizedBox(height: 12),
          NewsList(service: NewsService())
        ],
      ),
    );
  }
}