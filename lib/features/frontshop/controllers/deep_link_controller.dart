import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:get/get.dart';

/// Thin interface over [AppLinks] so tests can inject a fake without touching
/// the [AppLinks] singleton.
abstract class AppLinksAdapter {
  Future<Uri?> getInitialLink();
  Stream<Uri> get uriLinkStream;
}

/// Production adapter that delegates to the [AppLinks] singleton.
class _DefaultAppLinksAdapter implements AppLinksAdapter {
  final _appLinks = AppLinks();

  @override
  Future<Uri?> getInitialLink() => _appLinks.getInitialLink();

  @override
  Stream<Uri> get uriLinkStream => _appLinks.uriLinkStream;
}

/// Listens for incoming deep links (`https://easyriz.com/shop/<id>` and `/product/<id>`)
/// and navigates to the appropriate screen.
///
/// Registered permanently in _AppBinding so it is always active.
/// URL scheme:
///   `/shop/<shopUserId>`    → BaseRoutes.shopById
///   `/product/<productId>`  → BaseRoutes.productById
///   `/order/<orderId>`      → BaseRoutes.userOrderDetails
///
/// [adapter] is injectable for testing; defaults to the real [AppLinks] singleton.
class DeepLinkController extends GetxController {
  DeepLinkController({AppLinksAdapter? adapter})
      : _adapter = adapter ?? _DefaultAppLinksAdapter();

  static DeepLinkController get instance => Get.find();

  final AppLinksAdapter _adapter;

  @override
  void onInit() {
    super.onInit();
    _handleInitialLink();
    _adapter.uriLinkStream.listen(
      _navigate,
      onError: (e) => EasyRLoggerHelper.error('DeepLinkController stream error: $e'),
    );
  }

  Future<void> _handleInitialLink() async {
    try {
      if (kIsWeb) {
        // app_links returns null on web; read the browser URL directly instead.
        final uri = Uri.base;
        if (uri.pathSegments.isNotEmpty) _navigate(uri);
        return;
      }
      final uri = await _adapter.getInitialLink();
      if (uri != null) _navigate(uri);
    } catch (e) {
      EasyRLoggerHelper.error('DeepLinkController getInitialLink: $e');
    }
  }

  void _navigate(Uri uri) {
    final segments = uri.pathSegments;
    if (segments.length < 2) return;

    final type = segments[0];
    final id = segments[1];
    if (id.isEmpty) return;

    EasyRLoggerHelper.info('Deep link: type=$type id=$id');

    switch (type) {
      case 'shop':
        Get.toNamed(BaseRoutes.shopById, arguments: id);
        break;
      case 'product':
        Get.toNamed(BaseRoutes.productById, arguments: id);
        break;
      case 'order':
        Get.toNamed(BaseRoutes.userOrderDetails, arguments: id);
        break;
      default:
        EasyRLoggerHelper.warning('Deep link: unknown type "$type"');
    }
  }
}
