import 'package:easyriz/data/repositories/brand/brand_repository.dart';
import 'package:easyriz/data/repositories/product/product_repository.dart';
import 'package:easyriz/features/frontshop/controllers/brand_controller.dart';
import 'package:easyriz/features/shop/models/brands/brand_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/test_fixtures.dart';
import 'front_test_support.dart';

class MockBrandRepo extends Mock implements BrandRepository {}

class MockProductRepo extends Mock implements ProductRepository {}

BrandModel brand(String id, {bool featured = false}) =>
    BrandModel(id: id, userId: 'u', name: id, image: '', isFeatured: featured);

void main() {
  late MockBrandRepo repo;
  late FrontBrandController c;

  setUp(() async {
    await setUpFront();
    repo = putMockRepo<BrandRepository>(MockBrandRepo()) as MockBrandRepo;
    when(() => repo.getAllFrontBrands()).thenAnswer((_) async => []);
    c = FrontBrandController();
  });

  tearDown(tearDownFront);

  test('getFeaturedBrands keeps featured brands only, max 6', () async {
    when(() => repo.getAllFrontBrands()).thenAnswer((_) async =>
        [...List.generate(8, (i) => brand('f$i', featured: true)), brand('plain')]);

    c.getFeaturedBrands();
    await settle();

    expect(c.allBrands.length, 9);
    expect(c.featuredBrands.length, 6);
    expect(c.featuredBrands.every((b) => b.isFeatured), true);
    expect(c.isLoading.value, false);
  });

  test('getBrandsForCategory delegates to repository', () async {
    when(() => repo.getBrandsForCategory('c1')).thenAnswer((_) async => [brand('b')]);
    expect((await c.getBrandsForCategory('c1')).single.id, 'b');
  });

  test('getBrandProducts uses preferred currency', () async {
    final productRepo = putMockRepo<ProductRepository>(MockProductRepo());
    when(() => productRepo.getProductsForBrand(brandName: 'Nike', currency: 'FCFA', limit: 3))
        .thenAnswer((_) async => [TestFixtures.simpleProduct()]);

    expect(await c.getBrandProducts(brandName: 'Nike', limit: 3), hasLength(1));
  });

  testWidgets('getBrandsForCategory returns [] on error', (tester) async {
    await pumpGetApp(tester);
    when(() => repo.getBrandsForCategory(any())).thenThrow(Exception('x'));

    expect(await c.getBrandsForCategory('c'), isEmpty);
    await drainSnackbars(tester);
  });
}
