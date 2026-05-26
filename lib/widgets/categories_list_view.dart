import 'package:flutter/material.dart';
import 'package:news_app/models/category_model.dart';
import 'package:news_app/widgets/category_card.dart';

/// Horizontal list of categories displayed on the home screen.
class CategoriesListView extends StatelessWidget {
  const CategoriesListView({super.key});

  /// Local/static categories list (images come from the assets folder).
  final List<CategoryModel> categories = const [
    CategoryModel(catrgoryName: 'Business', image: 'assets/business.jpg'),
    CategoryModel(
      catrgoryName: 'Entertainment',
      image: 'assets/entertaiment.avif',
    ),
    CategoryModel(catrgoryName: 'General', image: 'assets/general.jpg'),
    CategoryModel(catrgoryName: 'Health', image: 'assets/health.avif'),
    CategoryModel(catrgoryName: 'Science', image: 'assets/science.avif'),
    CategoryModel(catrgoryName: 'Sports', image: 'assets/sports.jpg'),
    CategoryModel(catrgoryName: 'Technology', image: 'assets/technology.jpeg'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // Fixed height so the horizontal cards layout consistently.
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) =>
            CategoryCard(category: categories[index]),
      ),
    );
  }
}
