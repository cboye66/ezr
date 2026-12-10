import 'package:easyriz/data/repositories/brand/brand_repository.dart';
import 'package:easyriz/data/repositories/category/category_repository.dart';
import 'package:easyriz/features/shop/controllers/brand/brand_controller.dart';
import 'package:easyriz/features/shop/models/brands/brand_category_model.dart';
import 'package:easyriz/features/shop/models/brands/brand_model.dart';
import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';

import 'personal_support.dart';

class MockBrandRepo extends GetxController with Mock implements BrandRepository {}

class MockCategoryRepo extends GetxController with Mock implements CategoryRepository {}

BrandModel brand(String id, String name) => BrandModel(id: id, name: name, image: '', userId: 'u');

CategoryModel cat(String id) => CategoryModel(id: id, name: 'C$id', image: '', userId: 'u');

void main() {
  late MockBrandRepo repo;
  late BrandController controller;

  setUp(() async {
    await setUpPersonalDeps();
    repo = putRepo<BrandRepository>(MockBrandRepo()) as MockBrandRepo;
    final categoryRepo = putRepo<CategoryRepository>(MockCategoryRepo()) as MockCategoryRepo;
    when(() => categoryRepo.getAllCategories()).thenAnswer((_) async => [cat('c1'), cat('c2'), cat('c3')]);
    controller = BrandController();
    await Future<void>.delayed(Duration.zero);
  });

  tearDown(tearDownPersonalDeps);

  test('containsSearchQuery matches on name only, case-insensitively', () {
    expect(controller.containsSearchQuery(brand('1', 'Nike'), 'nIk'), isTrue);
    expect(controller.containsSearchQuery(brand('1', 'Nike'), 'adidas'), isFalse);
  });

  test('sortByName sorts case-insensitively', () {
    controller.filteredItems.assignAll([brand('1', 'zara'), brand('2', 'Adidas')]);
    controller.sortByName(1, true);
    expect(controller.filteredItems.map((b) => b.id), ['2', '1']);
  });

  test('fetchItems (with categories already loaded) attaches categories to each brand via the join table', () async {
    when(() => repo.getAllBrands()).thenAnswer((_) async => [brand('b1', 'Nike'), brand('b2', 'Puma')]);
    when(() => repo.getAllBrandCategories()).thenAnswer((_) async => [
          BrandCategoryModel(brandId: 'b1', categoryId: 'c1'),
          BrandCategoryModel(brandId: 'b1', categoryId: 'c3'),
        ]);

    final brands = await controller.fetchItems();

    expect(brands.first.brandCategories!.map((c) => c.id), ['c1', 'c3']);
    expect(brands.last.brandCategories, isEmpty);
  });
}
