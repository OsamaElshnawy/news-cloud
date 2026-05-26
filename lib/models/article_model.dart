/// Data model representing an article returned from NewsAPI.
class ArticleModel {
  /// Article image URL (may be null depending on the source).
  final String? image;

  /// Article headline.
  final String title;

  /// Short description / subtitle (may be null).
  final String? subTitle;

  /// Link to the full article (may be null).
  final String? url;

  ArticleModel({
    required this.image,
    required this.title,
    required this.subTitle,
    required this.url,
  });

  /// Creates an [ArticleModel] from the raw JSON map coming from NewsAPI.
  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      image: json['urlToImage'],
      title: json['title'],
      subTitle: json['description'],
      url: json['url'],
    );
  }
}
