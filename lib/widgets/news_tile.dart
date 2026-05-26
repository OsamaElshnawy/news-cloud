import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/utils/url_opener.dart';

/// UI tile for a single [ArticleModel].
///
/// - Shows a network image (or a fallback error image).
/// - Shows title + subtitle.
/// - Opens the article URL when tapped.
class NewsTile extends StatelessWidget {
  const NewsTile({super.key, required this.articleModel});
  final ArticleModel articleModel;

  void _open(BuildContext context) {
    final url = articleModel.url;

    // Guard against missing/empty URLs.
    if (url == null || url.isEmpty) return;

    debugPrint('Opening article url: $url');

    // Delegate platform/url handling to a dedicated utility.
    UrlOpener.openUrl(url: url);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _open(context),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(8),
            child: articleModel.image != null
                ? Image.network(
                    articleModel.image!,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  )
                : Image.asset(
                    'assets/error.jpg',
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
          ),
          const SizedBox(height: 12),
          Text(
            articleModel.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.black87,
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            // If subtitle is null, render a blank line (keeps spacing stable).
            articleModel.subTitle ?? ' ',
            maxLines: 2,
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
