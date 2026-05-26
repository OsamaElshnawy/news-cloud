import 'package:flutter/material.dart';
import 'package:news_app/widgets/news_list_view_builder.dart';

/// Screen that displays the list of articles for a given [category].
class CategoryView extends StatelessWidget {
  const CategoryView({super.key, required this.category});
  final String category;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(category)),
      body: CustomScrollView(
        slivers: [NewsListViewBuilder(category: category)],
      ),
    );
  }
}
