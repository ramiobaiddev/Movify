import 'package:movify/core/analytics/app_analytics.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:share_plus/share_plus.dart';

/// Opens the system share sheet for [text] and reports it. Reported when the
/// sheet opens: Android cannot say whether the user finished sharing.
Future<void> shareLink({
  required String text,
  required String contentType,
  required String itemId,
  String? subject,
}) async {
  getIt<AppAnalytics>().logShare(contentType: contentType, itemId: itemId);
  await SharePlus.instance.share(ShareParams(text: text, subject: subject));
}
