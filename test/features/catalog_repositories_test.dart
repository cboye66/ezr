import 'package:easyriz/data/repositories/banners/banners_repository.dart';
import 'package:easyriz/data/repositories/brand/brand_repository.dart';
import 'package:easyriz/data/repositories/category/category_repository.dart';
import 'package:easyriz/features/shop/models/Banners/banner_model.dart';
import 'package:easyriz/features/shop/models/brands/brand_model.dart';
import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../helpers/mock_supabase.dart';

void main() {
  late MockSupabaseClient supabase;

  setUp(() async {
    Get.reset();
    await GetIt.instance.reset();
    supabase = MockSupabaseClient();
    sl.registerSingleton<SupabaseClient>(supabase);
  });

  tearDown(() async {
    Get.reset();
    await GetIt.instance.reset();
  });

  FakeFilterBuilder stubTable(String table, {List<Map<String, dynamic>> rows = const [], Object? throwOn}) {
    final fb = FakeFilterBuilder(rows: rows, throwOn: throwOn);
    stubQueryBuilder(supabase, table, MockSupabaseQueryBuilder(), fb);
    return fb;
  }

  void stubUser(String? id) {
    final auth = MockGoTrueClient();
    when(() => supabase.auth).thenReturn(auth);
    if (id == null) {
      when(() => auth.currentUser).thenReturn(null);
    } else {
      final user = MockUser();
      when(() => user.id).thenReturn(id);
      when(() => auth.currentUser).thenReturn(user);
    }
  }

  group('BannerRepository', () {
    final bannerRow = {
      'id': 1,
      'imageUrl': 'http://img',
      'userId': 'u1',
      'targetScreen': '/x',
      'active': true,
    };

    test('getAllFrontBanners maps rows and defaults targetType', () async {
      stubTable('banners', rows: [bannerRow]);
      final banners = await BannerRepository().getAllFrontBanners();
      expect(banners.single.id, '1');
      expect(banners.single.targetType, 'route');
    });

    test('getAllFrontBanners wraps errors', () async {
      stubTable('banners', throwOn: Exception('db'));
      expect(BannerRepository().getAllFrontBanners(), throwsException);
    });

    test('getAllBanners returns empty when signed out', () async {
      stubUser(null);
      stubTable('banners', rows: [bannerRow]);
      expect(await BannerRepository().getAllBanners(), isEmpty);
    });

    test('getAllBanners returns rows when signed in', () async {
      stubUser('u1');
      stubTable('banners', rows: [bannerRow, {...bannerRow, 'id': 2}]);
      expect((await BannerRepository().getAllBanners()).length, 2);
    });

    test('createBanner returns inserted id as string', () async {
      stubTable('banners', rows: [{'id': 42}]);
      final id = await BannerRepository().createBanner(BannerModel(
          imageUrl: 'x', userId: 'u1', targetScreen: '/', active: true));
      expect(id, '42');
    });

    test('createBanner, updateBanner, deleteBanner wrap errors', () async {
      stubTable('banners', throwOn: Exception('boom'));
      final repo = BannerRepository();
      final model = BannerModel(id: '1', imageUrl: 'x', userId: 'u', targetScreen: '/', active: true);
      expect(repo.createBanner(model), throwsException);
      expect(repo.updateBanner(model), throwsException);
      expect(repo.deleteBanner('1'), throwsException);
    });

    test('updateBanner and deleteBanner succeed', () async {
      stubTable('banners');
      final repo = BannerRepository();
      await repo.updateBanner(BannerModel(id: '1', imageUrl: 'x', userId: 'u', targetScreen: '/', active: true));
      await repo.deleteBanner('1');
    });
  });

  group('BrandRepository', () {
    final brandRow = {'id': 1, 'userId': 'u1', 'name': 'Acme', 'image': '', 'isFeatured': true, 'productsCount': 3};
    final linkRow = {'id': 5, 'brandId': 1, 'categoryId': 9};

    test('getAllFrontBrands / getAllBrands map rows', () async {
      stubTable('brands', rows: [brandRow]);
      final repo = BrandRepository();
      expect((await repo.getAllFrontBrands()).single.name, 'Acme');
      expect((await repo.getAllBrands()).single.id, '1');
    });

    test('getAllBrandCategories and getCategoriesOfSpecificBrand', () async {
      stubTable('brands_categories', rows: [linkRow]);
      final repo = BrandRepository();
      final all = await repo.getAllBrandCategories();
      expect([all.single.brandId, all.single.categoryId], ['1', '9']);
      expect((await repo.getCategoriesOfSpecificBrand('1')).length, 1);
    });

    test('getBrandsForCategory resolves brand ids then brands', () async {
      stubTable('brands_categories', rows: [linkRow]);
      stubTable('brands', rows: [brandRow]);
      final brands = await BrandRepository().getBrandsForCategory('9');
      expect(brands.single.name, 'Acme');
    });

    test('read failures are wrapped in Exception', () async {
      stubTable('brands', throwOn: Exception('x'));
      expect(BrandRepository().getAllBrands(), throwsException);
    });

    test('createBrand returns id; failure rethrows string', () async {
      stubTable('brands', rows: [{'id': 7}]);
      final model = BrandModel(name: 'n', image: '', userId: 'u', isFeatured: false, productsCount: 0);
      expect(await BrandRepository().createBrand(model), '7');

      stubTable('brands', throwOn: Exception('fail'));
      expect(BrandRepository().createBrand(model), throwsA(isA<String>()));
    });

    test('deleteBrand is a no-op for brands when signed out, deletes when signed in', () async {
      stubTable('brands_categories');
      stubTable('brands');
      stubUser(null);
      await BrandRepository().deleteBrand('1');
      stubUser('u1');
      await BrandRepository().deleteBrand('1');
    });

    test('deleteBrandCategory / deleteBrandCategories wrap errors', () async {
      stubTable('brands_categories', throwOn: Exception('x'));
      final repo = BrandRepository();
      expect(repo.deleteBrandCategory('1'), throwsException);
      expect(repo.deleteBrandCategories('1'), throwsException);
    });
  });

  group('CategoryRepository', () {
    final catRow = {'id': 1, 'name': 'Shoes', 'userId': 'u', 'image': '', 'isFeatured': true};

    test('getAllFrontCategories / getAllCategories / getSubCategories', () async {
      stubTable('categories', rows: [catRow, {...catRow, 'id': 2, 'parentId': 1}]);
      final repo = CategoryRepository();
      expect((await repo.getAllFrontCategories()).length, 2);
      expect((await repo.getAllCategories()).length, 2);
      final subs = await repo.getSubCategories('1');
      expect(subs.last.parentId, '1');
    });

    test('getAllCategories wraps errors', () async {
      stubTable('categories', throwOn: Exception('x'));
      expect(CategoryRepository().getAllCategories(), throwsException);
    });

    test('createCategory returns id; failure rethrows string', () async {
      stubTable('categories', rows: [{'id': 3}]);
      final model = CategoryModel(name: 'n', image: '', isFeatured: false, userId: 'u', parentId: '');
      expect(await CategoryRepository().createCategory(model), '3');
      stubTable('categories', throwOn: Exception('x'));
      expect(CategoryRepository().createCategory(model), throwsA(isA<String>()));
    });

    test('deleteCategory cascades through link tables', () async {
      stubTable('brands_categories');
      stubTable('products_categories');
      stubTable('categories');
      await CategoryRepository().deleteCategory('1');
      verify(() => supabase.from('brands_categories')).called(1);
      verify(() => supabase.from('products_categories')).called(1);
      verify(() => supabase.from('categories')).called(1);
    });

    test('getProductsForCategory with no linked products returns empty', () async {
      stubTable('products_categories', rows: []);
      stubTable('products', rows: []);
      expect(await CategoryRepository().getProductsForCategory('1'), isEmpty);
      expect(await CategoryRepository().getProductsForCategory('1', limit: -1, currency: 'FCFA'), isEmpty);
    });
  });
}
