import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

/// Launches an external URL or relative web asset path safely.
Future<bool> openExternalUrl(String url) async {
  final uri = url.contains('://') ||
          url.startsWith('mailto:') ||
          url.startsWith('tel:')
      ? Uri.tryParse(url)
      : Uri.base.resolve(url);
  if (uri == null) return false;
  final launched = await launchUrl(
    uri,
    mode: LaunchMode.externalApplication,
  );
  if (!launched) {
    debugPrint('Could not open $url');
  }
  return launched;
}
