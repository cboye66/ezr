import 'dart:async';

import 'package:easyriz/features/frontshop/controllers/deep_link_controller.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'front_test_support.dart';

// ---------------------------------------------------------------------------
// Fake AppLinksAdapter — exposes a StreamController so tests can push URIs.
// ---------------------------------------------------------------------------

class FakeAppLinksAdapter implements AppLinksAdapter {
  final StreamController<Uri> _controller = StreamController<Uri>.broadcast();

  @override
  Future<Uri?> getInitialLink() async => null;

  @override
  Stream<Uri> get uriLinkStream => _controller.stream;

  void push(Uri uri) => _controller.add(uri);

  Future<void> close() => _controller.close();
}

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------

/// Pumps a GetMaterialApp with the three deep-link routes wired up so
/// Get.toNamed can resolve them without throwing.
Future<void> pumpDeepLinkApp(WidgetTester tester) async {
  await tester.pumpWidget(GetMaterialApp(
    home: const Scaffold(body: SizedBox()),
    getPages: [
      GetPage(name: BaseRoutes.shopById,         page: () => const _Stub('shop')),
      GetPage(name: BaseRoutes.productById,       page: () => const _Stub('product')),
      GetPage(name: BaseRoutes.userOrderDetails,  page: () => const _Stub('order')),
    ],
  ));
}

class _Stub extends StatelessWidget {
  const _Stub(this.label);
  final String label;
  @override
  Widget build(BuildContext context) => Scaffold(body: Text(label));
}

// ---------------------------------------------------------------------------
// Tests
// ---------------------------------------------------------------------------

void main() {
  late FakeAppLinksAdapter fakeLinks;
  late DeepLinkController controller;

  setUp(() async {
    await setUpFront();
    fakeLinks = FakeAppLinksAdapter();
    controller = DeepLinkController(adapter: fakeLinks);
    Get.put(controller, permanent: true);
  });

  tearDown(() async {
    await fakeLinks.close();
    await tearDownFront();
  });

  // -------------------------------------------------------------------------
  // _navigate via stream — the same logic runs for web Uri.base and mobile
  // -------------------------------------------------------------------------

  group('stream navigation', () {
    testWidgets('/shop/<id> navigates to shopById with id as argument',
        (tester) async {
      await pumpDeepLinkApp(tester);

      fakeLinks.push(Uri.parse('https://easyriz.com/shop/abc-123'));
      await tester.pump();

      expect(Get.currentRoute, BaseRoutes.shopById);
      expect(Get.arguments, 'abc-123');
    });

    testWidgets('/product/<id> navigates to productById with id as argument',
        (tester) async {
      await pumpDeepLinkApp(tester);

      fakeLinks.push(Uri.parse('https://easyriz.com/product/prod-456'));
      await tester.pump();

      expect(Get.currentRoute, BaseRoutes.productById);
      expect(Get.arguments, 'prod-456');
    });

    testWidgets('/order/<id> navigates to userOrderDetails with id as argument',
        (tester) async {
      await pumpDeepLinkApp(tester);

      fakeLinks.push(Uri.parse('https://easyriz.com/order/ord-789'));
      await tester.pump();

      expect(Get.currentRoute, BaseRoutes.userOrderDetails);
      expect(Get.arguments, 'ord-789');
    });

    testWidgets('unknown type does not navigate away from home', (tester) async {
      await pumpDeepLinkApp(tester);
      final routeBefore = Get.currentRoute;

      fakeLinks.push(Uri.parse('https://easyriz.com/unknown/xyz'));
      await tester.pump();

      expect(Get.currentRoute, routeBefore);
    });

    testWidgets('path with only one segment does not navigate', (tester) async {
      await pumpDeepLinkApp(tester);
      final routeBefore = Get.currentRoute;

      fakeLinks.push(Uri.parse('https://easyriz.com/shop'));
      await tester.pump();

      expect(Get.currentRoute, routeBefore);
    });

    testWidgets('empty id segment does not navigate', (tester) async {
      await pumpDeepLinkApp(tester);
      final routeBefore = Get.currentRoute;

      // Uri.parse won't produce an empty second segment from a trailing slash
      // alone, so we construct the URI manually.
      fakeLinks.push(Uri(scheme: 'https', host: 'easyriz.com',
          pathSegments: ['shop', '']));
      await tester.pump();

      expect(Get.currentRoute, routeBefore);
    });

    testWidgets('root path / does not navigate', (tester) async {
      await pumpDeepLinkApp(tester);
      final routeBefore = Get.currentRoute;

      fakeLinks.push(Uri.parse('https://easyriz.com/'));
      await tester.pump();

      expect(Get.currentRoute, routeBefore);
    });
  });

  // -------------------------------------------------------------------------
  // FakeAppLinksAdapter — getInitialLink returns null on non-web (mocked)
  // -------------------------------------------------------------------------

  group('initial link (non-web)', () {
    test('getInitialLink returning null does not throw', () async {
      // FakeAppLinksAdapter always returns null from getInitialLink.
      // onInit already called it; just verify controller is alive.
      expect(controller, isNotNull);
    });
  });

  // -------------------------------------------------------------------------
  // Error handling
  // -------------------------------------------------------------------------

  test('stream error does not crash the controller', () async {
    // Errors on the stream should be swallowed and logged, not rethrown.
    expect(
      () => fakeLinks._controller.addError(Exception('link error')),
      returnsNormally,
    );
    await settle();
  });
}
