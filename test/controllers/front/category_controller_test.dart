import 'package:easyriz/data/repositories/category/category_repository.dart';
import 'package:easyriz/features/frontshop/controllers/category_controller.dart';
import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/test_fixtures.dart';
import 'front_test_support.dart';

class MockCategoryRepo extends Mock implements CategoryRepository {}

CategoryModel cat(String id, {bool featured = false, String? parent}) =>
    CategoryModel(id: id, name: id, image: '', userId: 'u', isFeatured: featured, parentId: parent);

void main() {
  late MockCategoryRepo repo;
  late FrontCategoryController c;

  setUp(() async {
    await setUpFront();
    repo = putMockRepo<CategoryRepository>(MockCategoryRepo()) as MockCategoryRepo;
    when(() => repo.getAllFrontCategories()).thenAnswer((_) async => []);
    c = FrontCategoryController();
  });

  tearDown(tearDownFront);

  test('fetchCategories keeps only featured root categories, max 8', () async {
    final all = [
      ...List.generate(10, (i) => cat('root$i', featured: true)),
      cat('child', featured: true, parent: 'root0'),
      cat('plain'),
    ];
    when(() => repo.getAllFrontCategories()).thenAnswer((_) async => all);

    c.fetchCategories();
    await settle();

    expect(c.allCategories.length, 12);
    expect(c.featuredCategories.length, 8);
    expect(c.featuredCategories.every((x) => x.parentId == null && x.isFeatured), true);
    expect(c.isLoading.value, false);
  });

  test('fetchCategories does not refetch when categories already loaded', () async {
    c.allCategories.add(cat('x', featured: true));

    c.fetchCategories();
    await settle();

    verifyNever(() => repo.getAllFrontCategories());
    expect(c.featuredCategories.single.id, 'x');
  });

  test('getSubCategories and getCategoryProducts pass currency/limit through', () async {
    when(() => repo.getSubCategories('p')).thenAnswer((_) async => [cat('s')]);
    when(() => repo.getProductsForCategory('c1', limit: 2, currency: 'FCFA'))
        .thenAnswer((_) async => [TestFixtures.simpleProduct()]);

    expect((await c.getSubCategories('p')).single.id, 's');
    expect(await c.getCategoryProducts(categoryId: 'c1', limit: 2), hasLength(1));
  });

  testWidgets('getSubCategories returns [] on error', (tester) async {
    await pumpGetApp(tester);
    when(() => repo.getSubCategories(any())).thenThrow(Exception('x'));

    expect(await c.getSubCategories('p'), isEmpty);
    await drainSnackbars(tester);
  });
}
