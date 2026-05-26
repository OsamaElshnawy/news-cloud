import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/services/news_service.dart';
import 'package:news_app/widgets/news_list_view.dart';

/// Stateful widget that fetches news articles for a category and renders them.
///
/// Uses a [FutureBuilder] so the UI stays responsive while the network request runs.
class NewsListViewBuilder extends StatefulWidget {
  const NewsListViewBuilder({super.key, required this.category});
  final String category;

  @override
  State<NewsListViewBuilder> createState() => _NewsListViewBuilderState();
}

class _NewsListViewBuilderState extends State<NewsListViewBuilder> {
  /// Stored future so it is created once in initState (not on every build).
  late final Future<List<ArticleModel>> future;

  @override
  void initState() {
    super.initState();

    // Fetch articles for the selected category.
    future = NewsService(Dio()).getGeneralNews(category: widget.category);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ArticleModel>>(
      future: future,
      builder: (context, snapshot) {
        // When data is available, render the sliver list.
        if (snapshot.hasData) {
          return NewsListView(articles: snapshot.data!);
        }

        // If something goes wrong (API error, decoding error, etc.), show a friendly message.
        if (snapshot.hasError) {
          return SliverFillRemaining(
            child: Center(
              child: Text(
                'Oops! No news found. Try again later.',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        // Default/loading state.
        return const SliverFillRemaining(
          child: Center(child: CircularProgressIndicator()),
        );
      },
    );
  }
}
