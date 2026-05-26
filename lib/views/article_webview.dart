import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// Displays a single news article inside an in-app WebView.
///
/// This widget expects:
/// - [url]: the article URL to load.
/// - [title]: the title shown in the AppBar.
class ArticleWebView extends StatefulWidget {
  const ArticleWebView({super.key, required this.url, required this.title});

  final String url;
  final String title;

  @override
  State<ArticleWebView> createState() => _ArticleWebViewState();
}

class _ArticleWebViewState extends State<ArticleWebView> {
  /// WebView controller used to load the article and render the WebView.
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();

    // Create the controller once, then load the requested article URL.
    // JavaScript is enabled because many news pages rely on it.
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Transparent app bar to keep the UI consistent with the rest of the app.
      appBar: AppBar(
        title: Text(widget.title, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
      // Render the WebView using the controller initialized in initState.
      body: WebViewWidget(controller: _controller),
    );
  }
}
