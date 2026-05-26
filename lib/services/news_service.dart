import 'package:dio/dio.dart';
import 'package:news_app/models/article_model.dart';

/// Handles all networking for fetching news from NewsAPI.
class NewsService {
  final Dio dio;
  NewsService(this.dio);

  /// Fetches top headlines for the given [category].
  ///
  /// Returns an empty list if the request fails, so the UI can keep rendering.
  Future<List<ArticleModel>> getGeneralNews({required String category}) async {
    try {
      // Call NewsAPI top-headlines endpoint.
      final response = await dio.get(
        'https://newsapi.org/v2/top-headlines?apiKey=869469cf8f934792a4643cc3bbe1e9af&country=us&category=$category',
      );

      // Decode the response into a strongly-typed list.
      final jsonData = response.data as Map<String, dynamic>;
      final articles = (jsonData['articles'] ?? []) as List<dynamic>;

      return articles
          .map((e) => ArticleModel.fromJson(e))
          .toList(growable: false);
    } catch (e) {
      // Keep UI stable even if API fails.
      // ignore: avoid_print
      print(e);
      return [];
    }
  }
}
