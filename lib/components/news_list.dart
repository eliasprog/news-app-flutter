import 'package:flutter/material.dart';
import 'package:news_app/models/colors.dart';
import 'package:news_app/models/news_response.dart';
import 'package:news_app/components/news_cell.dart';
import 'package:news_app/service/service.dart';

class NewsList extends StatefulWidget {
  final NewsService service;

  const NewsList({
     super.key,
     required this.service
  });

  @override
  State<NewsList> createState() => _NewsListState();
}

class _NewsListState extends State<NewsList> {
  late Future<NewsResponse> response;

  @override
  void initState() {
    super.initState();
    response = widget.service.fetchNews();
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: FutureBuilder(
        future: response,
        builder: (context, snapshot) {

          if (snapshot.hasData) {
            return ListView.separated(
              padding: EdgeInsets.only(left: 16, right: 16),
              itemBuilder: (context, index) {
                return NewsCell(result: snapshot.data!.results[index]);
              },
              itemCount: snapshot.data!.results.length,
              separatorBuilder: (context, index) => SizedBox(height: 10),
            );

          } else if (snapshot.hasError) {
            return Text('Faild');
          }

          return Center(
            child: CircularProgressIndicator(
              color: NewsColors.blue,
            )
          );
        },
      ),
    );
  }
}

