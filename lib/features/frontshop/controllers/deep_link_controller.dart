import 'package:app_links/app_links.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:get/get.dart';

/// Listens for incoming deep links (`https://easyriz.com/shop/<id>` and `/product/<id>`)
/// and navigates to the appropriate screen.
///
/// Registered permanently in _AppBinding so it is always active.
/// URL scheme:
///   `/shop/<shopUserId>`    → BaseRoutes.shopById
///   `/product/<productId>`  → BaseRoutes.productById
class DeepLinkController extends GetxController {
  static DeepLinkController get instance => Get.find();

  final _appLinks = AppLinks();

  @override
  void onInit() {
    super.onInit();
    _handleInitialLink();
    _appLinks.uriLinkStream.listen(
      _navigate,
      onError: (e) => EasyRLoggerHelper.error('DeepLinkController stream error: $e'),
    );
  }

  Future<void> _handleInitialLink() async {
    try {
      final uri = await _appLinks.getInitialLink();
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
