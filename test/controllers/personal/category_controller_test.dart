import 'package:easyriz/data/repositories/category/category_repository.dart';
import 'package:easyriz/features/shop/controllers/category/category_controller.dart';
import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';

import 'personal_support.dart';

class MockCategoryRepo extends GetxController with Mock implements CategoryRepository {}

CategoryModel cat(String id, String name) => CategoryModel(id: id, name: name, image: '', userId: 'u');

void main() {
  late MockCategoryRepo repo;
  late CategoryController controller;

  setUp(() async {
    await setUpPersonalDeps();
    repo = putRepo<CategoryRepository>(MockCategoryRepo()) as MockCategoryRepo;
    controller = CategoryController();
  });

  tearDown(tearDownPersonalDeps);

  test('fetchData loads items into all/filtered lists and sizes selectedRows', () async {
    when(() => repo.getAllCategories()).thenAnswer((_) async => [cat('1', 'Shoes'), cat('2', 'Bags')]);

    controller.fetchData();
    await Future<void>.delayed(Duration.zero);

    expect(controller.allItems.length, 2);
    expect(controller.filteredItems.length, 2);
    expect(controller.selectedRows, [false, false]);
    expect(controller.isLoading.value, isFalse);
  });

  test('searchQuery is case-insensitive on name', () {
    controller.allItems.assignAll([cat('1', 'Shoes'), cat('2', 'Bags')]);
    controller.searchQuery('SHO');
    expect(controller.filteredItems.map((c) => c.id), ['1']);
  });

  test('sortByName orders filtered items and records the sort state', () {
    controller.filteredItems.assignAll([cat('1', 'beta'), cat('2', 'Alpha')]);

    controller.sortByName(1, true);
    expect(controller.filteredItems.map((c) => c.id), ['2', '1']);

    controller.sortByName(1, false);
    expect(controller.filteredItems.map((c) => c.id), ['1', '2']);
    expect(controller.sortAscending.value, isFalse);
  });

  test('add/remove helpers keep lists and selectedRows in sync', () {
    final a = cat('1', 'A');
    controller.addItemToLists(a);
    controller.addItemToLists(cat('2', 'B'));
    expect(controller.selectedRows.length, 2);

    controller.removeItemFromLists(a);
    expect(controller.allItems.length, 1);
    expect(controller.filteredItems.length, 1);
    expect(controller.selectedRows.length, 1);
  });

  testWidgets('deleteOnConfirm deletes remotely then removes the item locally', (tester) async {
    await pumpLocalizedApp(tester);
    final item = cat('1', 'A');
    controller.addItemToLists(item);
    when(() => repo.deleteCategory('1')).thenAnswer((_) async {});

    await controller.deleteOnConfirm(item);
    await tester.pump(const Duration(seconds: 5));

    verify(() => repo.deleteCategory('1')).called(1);
    expect(controller.allItems, isEmpty);
  });

  testWidgets('deleteOnConfirm keeps the item when the repository fails', (tester) async {
    await pumpLocalizedApp(tester);
    final item = cat('1', 'A');
    controller.addItemToLists(item);
    when(() => repo.deleteCategory(any())).thenThrow(Exception('fk'));

    await controller.deleteOnConfirm(item);
    await tester.pump(const Duration(seconds: 5));

    expect(controller.allItems, [item]);
  });
}
