import 'package:flutter/material.dart';
import 'package:news_app/views/home_view.dart';

void main() {
  // App entry point.
  runApp(const NewsApp());
}

/// Root widget for the app.
///
/// Currently it only routes to [HomeView].
class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'News Cloud',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomeView(),
    );
  }
}
