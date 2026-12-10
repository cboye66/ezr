import 'package:easyriz/data/repositories/product/product_repository.dart';
import 'package:easyriz/data/repositories/review/review_repository.dart';
import 'package:easyriz/data/repositories/setting/setting_repository.dart';
import 'package:easyriz/features/frontshop/controllers/shop_controller.dart';
import 'package:easyriz/features/personalization/models/settings/setting_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/test_fixtures.dart';
import 'front_test_support.dart';

class MockSettingsRepo extends Mock implements SettingsRepository {}

class MockProductRepo extends Mock implements ProductRepository {}

class MockReviewRepo extends Mock implements ReviewRepository {}

SettingsModel shop(String id, String name) => SettingsModel(userId: id, businessName: name);

void main() {
  late MockSettingsRepo settings;
  late MockProductRepo products;
  late MockReviewRepo reviews;
  late FrontShopController c;

  setUp(() async {
    await setUpFront();
    settings = putMockRepo<SettingsRepository>(MockSettingsRepo()) as MockSettingsRepo;
    products = putMockRepo<ProductRepository>(MockProductRepo()) as MockProductRepo;
    reviews = putMockRepo<ReviewRepository>(MockReviewRepo()) as MockReviewRepo;
    c = FrontShopController();
  });

  tearDown(tearDownFront);

  test('getFeaturedShops batch-loads counts and ratings; featured excludes unnamed shops (max 4)', () async {
    final shops = [shop('u0', ''), ...List.generate(5, (i) => shop('u${i + 1}', 'Shop ${i + 1}'))];
    when(() => settings.getAllFrontShops()).thenAnswer((_) async => shops);
    when(() => products.getShopProductCounts(any(), currency: 'FCFA')).thenAnswer((_) async => {'u1': 3});
    when(() => reviews.fetchAverageRatingsForShops(any())).thenAnswer((_) async => {'u1': 4.5});

    c.getFeaturedShops();
    await settle();

    expect(c.allShops.length, 6);
    expect(c.featuredShops.map((s) => s.userId), ['u1', 'u2', 'u3', 'u4']);
    expect(c.shopProductCounts['u1'], 3);
    expect(c.shopAverageRatings['u1'], 4.5);
    expect(c.isLoading.value, false);
    verify(() => products.getShopProductCounts(shops.map((s) => s.userId).toList(), currency: 'FCFA')).called(1);
  });

  test('getShopProducts passes owner, currency and limit', () async {
    when(() => products.getProductsForShop(shopOwner: 'u1', currency: 'FCFA', limit: 2))
        .thenAnswer((_) async => [TestFixtures.simpleProduct()]);

    expect(await c.getShopProducts(shopOwner: 'u1', limit: 2), hasLength(1));
  });

  testWidgets('getShopProducts returns [] on error', (tester) async {
    await pumpGetApp(tester);
    when(() => products.getProductsForShop(shopOwner: any(named: 'shopOwner'), currency: any(named: 'currency'), limit: any(named: 'limit')))
        .thenThrow(Exception('x'));

    expect(await c.getShopProducts(shopOwner: 'u1'), isEmpty);
    await drainSnackbars(tester);
  });
}
