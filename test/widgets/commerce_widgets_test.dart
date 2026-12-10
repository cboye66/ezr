import 'package:easyriz/common/widgets/products/favourite_icon/favourite_icon.dart';
import 'package:easyriz/common/widgets/shops/shop_card.dart';
import 'package:easyriz/features/frontshop/controllers/favourite_controller.dart';
import 'package:easyriz/features/frontshop/controllers/shop_controller.dart';
import 'package:easyriz/features/personalization/models/settings/setting_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/local_storage/storage_utility.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/mock_local_storage.dart';
import 'pump_app.dart';

class _FakeShopController extends GetxController
    with Mock
    implements FrontShopController {
  @override
  final RxMap<String, int> shopProductCounts = <String, int>{}.obs;
  @override
  final RxMap<String, double> shopAverageRatings = <String, double>{}.obs;
}

class _FakeFavourites extends GetxController
    with Mock
    implements FavouritesController {
  final favs = <String>{}.obs;
  @override
  bool isFavourite(String productId) => favs.contains(productId);
  @override
  void toggleFavouriteStatus(String productId) {
    favs.contains(productId) ? favs.remove(productId) : favs.add(productId);
  }
}

void main() {
  setUp(() async {
    Get.reset();
    await sl.reset();
    sl.registerSingleton<EasyRLocalStorage>(MockEasyRLocalStorage());
  });
  tearDown(() async {
    Get.reset();
    await sl.reset();
  });

  group('EasyRShopCard', () {
    final shop = SettingsModel(userId: 'u1', businessName: 'Acme Store');

    testWidgets('shows name, product count and rating', (tester) async {
      final c = Get.put<FrontShopController>(_FakeShopController());
      c.shopProductCounts['u1'] = 7;
      c.shopAverageRatings['u1'] = 4.5;
      await pumpApp(tester, EasyRShopCard(shop: shop));
      expect(find.text('Acme Store'), findsOneWidget);
      expect(find.text('7 products'), findsOneWidget);
      expect(find.text('4.5'), findsOneWidget);
    });

    testWidgets('defaults to 0 products with no rating and handles tap',
        (tester) async {
      Get.put<FrontShopController>(_FakeShopController());
      var tapped = false;
      await pumpApp(
          tester, EasyRShopCard(shop: shop, onTap: () => tapped = true));
      expect(find.text('0 products'), findsOneWidget);
      expect(find.byIcon(Iconsax.star5), findsNothing);
      await tester.tap(find.text('Acme Store'));
      expect(tapped, isTrue);
    });
  });

  group('EasyRFavouriteIcon', () {
    testWidgets('toggles between outline and filled heart', (tester) async {
      Get.put<FavouritesController>(_FakeFavourites());
      await pumpApp(tester, const EasyRFavouriteIcon(productId: 'p1'));
      expect(find.byIcon(Iconsax.heart), findsOneWidget);
      await tester.tap(find.byType(IconButton));
      await tester.pump();
      expect(find.byIcon(Iconsax.heart5), findsOneWidget);
      await tester.tap(find.byType(IconButton));
      await tester.pump();
      expect(find.byIcon(Iconsax.heart), findsOneWidget);
    });
  });
}
