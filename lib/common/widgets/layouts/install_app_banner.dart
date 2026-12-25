import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

const String kPlayStoreUrl = 'https://play.google.com/store/apps/details?id=com.boyebuilds.easyriz';
// Set once the App Store listing exists; the banner stays hidden on iOS until then.
const String kAppStoreUrl = '';

/// Store URL for the current mobile platform, or null when not applicable.
String? installStoreUrl(TargetPlatform platform) {
  switch (platform) {
    case TargetPlatform.android:
      return kPlayStoreUrl;
    case TargetPlatform.iOS:
      return kAppStoreUrl.isEmpty ? null : kAppStoreUrl;
    default:
      return null;
  }
}

/// Shows a dismissible "Get the app" banner above [child] when the Flutter web
/// build is opened in a mobile browser. Does nothing on native apps or desktop web.
class InstallAppBanner extends StatefulWidget {
  const InstallAppBanner({
    super.key,
    required this.child,
    this.isWeb = kIsWeb,
    this.platform,
    this.onOpenStore,
  });

  final Widget child;
  final bool isWeb;
  final TargetPlatform? platform;
  final Future<void> Function(Uri url)? onOpenStore;

  @override
  State<InstallAppBanner> createState() => _InstallAppBannerState();
}

class _InstallAppBannerState extends State<InstallAppBanner> {
  bool _dismissed = false;

  Future<void> _open(String url) async {
    try {
      final uri = Uri.parse(url);
      if (widget.onOpenStore != null) {
        await widget.onOpenStore!(uri);
      } else {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      EasyRLoggerHelper.error('InstallAppBanner: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final url = widget.isWeb ? installStoreUrl(widget.platform ?? defaultTargetPlatform) : null;
    if (url == null || _dismissed) return widget.child;

    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Column(
      children: [
        Material(
          color: EasyRColors.primary,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.installAppBannerMessage,
                      style: theme.textTheme.bodySmall?.copyWith(color: EasyRColors.white),
                    ),
                  ),
                  TextButton(
                    onPressed: () => _open(url),
                    style: TextButton.styleFrom(foregroundColor: EasyRColors.white),
                    child: Text(l10n.installAppBannerAction),
                  ),
                  IconButton(
                    tooltip: l10n.installAppBannerDismiss,
                    icon: const Icon(Icons.close, size: 18, color: EasyRColors.white),
                    onPressed: () => setState(() => _dismissed = true),
                  ),
                ],
              ),
            ),
          ),
        ),
        Expanded(child: MediaQuery.removePadding(context: context, removeTop: true, child: widget.child)),
      ],
    );
  }
}
