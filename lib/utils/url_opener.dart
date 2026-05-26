import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

/// Utility to open a URL safely based on platform.
class UrlOpener {
  static Future<void> openUrl({required String url}) async {
    // Parse the string into a valid URI.
    final uri = Uri.tryParse(url);
    if (uri == null) return;

    // On web, opening in a new tab/window is usually the most reliable.
    // (webview_flutter behavior differs across platforms.)
    if (kIsWeb) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
      return;
    }

    // On mobile/desktop, try to open using an in-app browser view.
    await launchUrl(uri, mode: LaunchMode.inAppBrowserView);
  }
}
