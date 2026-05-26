import 'package:flutter/material.dart';
import 'package:news_app/widgets/categories_list_view.dart';
import 'package:news_app/widgets/news_list_view_builder.dart';

/// Home screen that shows:
/// - Horizontal category chips/cards
/// - A list of top headlines for a selected/default category
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Row(
          children: [
            const Text('News', style: TextStyle(color: Colors.black)),
            const Text('Cloud', style: TextStyle(color: Colors.orange)),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: const CategoriesListView()),
            const SliverToBoxAdapter(child: SizedBox(height: 16)),
            NewsListViewBuilder(category: 'general'),
          ],
        ),
      ),
    );
  }
}
