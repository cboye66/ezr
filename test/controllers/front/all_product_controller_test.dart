import 'package:easyriz/data/repositories/product/product_repository.dart';
import 'package:easyriz/features/frontshop/controllers/all_product_controller.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/test_fixtures.dart';
import 'front_test_support.dart';

class MockProductRepo extends Mock implements ProductRepository {}

void main() {
  late MockProductRepo repo;
  late AllProductsController c;

  ProductModel p(String id, String title, double price, {double sale = 0, DateTime? at}) {
    final m = TestFixtures.simpleProduct(id: id, title: title, price: price, salePrice: sale);
    m.createdAt = at;
    return m;
  }

  setUp(() async {
    await setUpFront();
    repo = putMockRepo<ProductRepository>(MockProductRepo()) as MockProductRepo;
    c = AllProductsController();
    c.products.assignAll([
      p('1', 'Banana', 300, sale: 100, at: DateTime(2024, 3)),
      p('2', 'Apple', 100, at: DateTime(2024, 1)),
      p('3', 'Cherry', 200, sale: 150, at: DateTime(2024, 2)),
    ]);
  });

  tearDown(tearDownFront);

  List<String> ids() => c.products.map((x) => x.id!).toList();

  test('sortProducts by Name / prices / Newest / Sale / fallback', () {
    c.sortProducts('Name');
    expect(ids(), ['2', '1', '3']);
    c.sortProducts('Higher Price');
    expect(ids(), ['1', '3', '2']);
    c.sortProducts('Lower Price');
    expect(ids(), ['2', '3', '1']);
    c.sortProducts('Newest');
    expect(ids(), ['2', '3', '1']);
    c.sortProducts('Sale');
    expect(ids().last, '2'); // non-sale last, higher sale price first
    expect(ids().first, '3');
    c.sortProducts('Other');
    expect(ids(), ['3', '1', '2']); // title descending
    expect(c.selectedSortOption.value, 'Other');
  });

  test('assignProducts replaces list and sorts by name', () {
    c.assignProducts([p('9', 'Zed', 1), p('8', 'Alpha', 1)]);
    expect(ids(), ['8', '9']);
    expect(c.selectedSortOption.value, 'Name');
  });

  test('getAllProductsByQuery fetches featured products with currency', () async {
    when(() => repo.getAllFeaturedProducts(currency: 'FCFA')).thenAnswer((_) async => [p('1', 'A', 1)]);
    expect(await c.getAllProductsByQuery('a'), hasLength(1));
  });
}
