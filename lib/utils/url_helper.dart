import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:arun_portfolio/data/portfolio_data.dart';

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

/// Opens Gmail compose in the Gmail mobile app when available on mobile,
/// falling back to Gmail web compose otherwise.
Future<bool> openGmailCompose({
  String subject = 'Portfolio enquiry',
  String body = '',
}) async {
  final webUrl = PortfolioLinks.gmailComposeUrl(subject: subject, body: body);
  final isAndroid = defaultTargetPlatform == TargetPlatform.android;
  final isIos = defaultTargetPlatform == TargetPlatform.iOS;

  if (!isAndroid && !isIos) {
    return openExternalUrl(webUrl);
  }

  if (kIsWeb && isAndroid) {
    final intentUri = Uri.parse(
      PortfolioLinks.gmailAndroidIntentUrl(subject: subject, body: body),
    );
    if (await launchUrl(intentUri, mode: LaunchMode.platformDefault)) {
      return true;
    }
    return openExternalUrl(webUrl);
  }

  final appUri = Uri.parse(
    PortfolioLinks.gmailAppUrl(subject: subject, body: body),
  );
  if (!kIsWeb && await canLaunchUrl(appUri)) {
    if (await launchUrl(appUri, mode: LaunchMode.externalApplication)) {
      return true;
    }
  }

  if (kIsWeb && isIos) {
    if (await launchUrl(appUri, mode: LaunchMode.externalApplication)) {
      return true;
    }
  }

  return openExternalUrl(webUrl);
}
