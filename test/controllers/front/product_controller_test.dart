import 'package:easyriz/data/repositories/product/product_repository.dart';
import 'package:easyriz/features/frontshop/controllers/product_controller.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/test_fixtures.dart';
import 'front_test_support.dart';

class MockProductRepo extends Mock implements ProductRepository {}

void main() {
  late MockProductRepo repo;
  late FrontProductController c;

  setUp(() async {
    await setUpFront();
    repo = MockProductRepo();
    putMockRepo<ProductRepository>(repo);
    when(() => repo.getFeaturedProducts(currency: any(named: 'currency'))).thenAnswer((_) async => []);
    c = FrontProductController();
  });

  tearDown(tearDownFront);

  test('fetchFeaturedProducts loads all and keeps at most 4 featured', () async {
    final products = List.generate(6, (i) => TestFixtures.simpleProduct(id: 'p$i'));
    products[0].isFeatured = false;
    when(() => repo.getFeaturedProducts(currency: 'FCFA')).thenAnswer((_) async => products);

    c.fetchFeaturedProducts();
    await settle();

    expect(c.allProducts.length, 6);
    expect(c.featuredProducts.map((p) => p.id), ['p1', 'p2', 'p3', 'p4']);
    expect(c.isLoading.value, false);
  });

  group('search', () {
    final matching = TestFixtures.simpleProduct(id: 'a', title: 'Red Shoes');
    final other = TestFixtures.simpleProduct(id: 'b', title: 'Blue Hat');

    setUp(() {
      Get.put<FrontProductController>(c);
      when(() => repo.getAllFeaturedProducts(currency: any(named: 'currency'))).thenAnswer((_) async => [matching, other]);
    });

    test('queries of 2 chars or fewer clear results without fetching', () async {
      c.searchResults.add(matching);
      c.searchQuery.value = 'sh';
      await Future<void>.delayed(const Duration(milliseconds: 500));

      expect(c.searchResults, isEmpty);
      verifyNever(() => repo.getAllFeaturedProducts(currency: any(named: 'currency')));
    });

    test('debounced query filters by title case-insensitively', () async {
      c.searchQuery.value = 'SHOE';
      await Future<void>.delayed(const Duration(milliseconds: 500));

      expect(c.searchResults.map((p) => p.id), ['a']);
      expect(c.isSearching.value, false);
    });

    test('repository failure clears results and resets isSearching', () async {
      when(() => repo.getAllFeaturedProducts(currency: any(named: 'currency'))).thenThrow(Exception('boom'));
      c.searchResults.add(matching);
      c.searchQuery.value = 'shoes';
      await Future<void>.delayed(const Duration(milliseconds: 500));

      expect(c.searchResults, isEmpty);
      expect(c.isSearching.value, false);
    });
  });

  group('helpers', () {
    test('calculateSalePercentage', () {
      expect(c.calculateSalePercentage(1000, 750), '25');
      expect(c.calculateSalePercentage(1000, null), isNull);
      expect(c.calculateSalePercentage(1000, 0), isNull);
      expect(c.calculateSalePercentage(1000, 1500), isNull);
      expect(c.calculateSalePercentage(0, 10), isNull);
    });

    test('getProductStockStatus', () {
      expect(c.getProductStockStatus(1), 'In Stock');
      expect(c.getProductStockStatus(0), 'Out of Stock');
    });

    test('getProductPrice single product prefers sale price', () {
      final ProductModel p = TestFixtures.simpleProduct(price: 100, salePrice: 80);
      expect(c.getProductPrice(p), '80.0');
    });
  });
}
