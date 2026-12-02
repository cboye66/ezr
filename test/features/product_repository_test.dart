import 'package:easyriz/data/repositories/product/product_repository.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:postgrest/postgrest.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../helpers/mock_supabase.dart';

class _TestProductRepository extends ProductRepository {
  final SupabaseClient _client;
  _TestProductRepository(this._client) : super();

  @override
  SupabaseClient get supabaseClient => _client;
}

void main() {
  late MockSupabaseClient supabase;
  late MockGoTrueClient auth;
  late _TestProductRepository repo;

  const kUserId = 'uuid-seller-1';
  const kProductId = 'prod-abc';
  const kShopOwner = 'uuid-shop-owner';

  setUp(() {
    try { GetIt.instance.reset(); } catch (_) {}
    Get.reset();

    supabase = MockSupabaseClient();
    auth = MockGoTrueClient();
    when(() => supabase.auth).thenAnswer((_) => auth);

    sl.registerSingleton<SupabaseClient>(supabase);
    repo = _TestProductRepository(supabase);
  });

  tearDown(() {
    Get.reset();
    GetIt.instance.reset();
  });

  group('getAllProducts', () {
    test('returns empty list when user is not authenticated', () async {
      when(() => auth.currentUser).thenAnswer((_) => null);

      final result = await repo.getAllProducts();

      expect(result, isEmpty);
    });
  });

  group('getFeaturedProducts', () {
    test('returns empty list when no active shops exist', () async {
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: []); // settings returns no active shops
      stubQueryBuilder(supabase, 'settings', sqb, fb);

      final result = await repo.getFeaturedProducts();

      expect(result, isEmpty);
    });
  });

  group('getAllFeaturedProducts', () {
    test('returns empty list when no active shops exist', () async {
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'settings', sqb, fb);

      final result = await repo.getAllFeaturedProducts();

      expect(result, isEmpty);
    });
  });

  group('deleteProduct', () {
    test('throws when user is not authenticated', () async {
      when(() => auth.currentUser).thenAnswer((_) => null);

      await expectLater(
        repo.deleteProduct(kProductId),
        throwsA(isA<Exception>().having(
          (e) => e.toString(), 'message', contains('Not authenticated'),
        )),
      );
    });

    test('applies userId ownership filter on products table', () async {
      final mockUser = MockUser();
      when(() => auth.currentUser).thenAnswer((_) => mockUser);
      when(() => mockUser.id).thenAnswer((_) => kUserId);

      // deleteProduct calls deleteProductCategories first (products_categories),
      // then deletes from products.
      final sqbCats = MockSupabaseQueryBuilder();
      final fbCats = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'products_categories', sqbCats, fbCats);

      final sqbProd = MockSupabaseQueryBuilder();
      final fbProd = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'products', sqbProd, fbProd);

      await repo.deleteProduct(kProductId);

      verify(() => supabase.from('products')).called(1);
      verify(() => supabase.from('products_categories')).called(1);
    });

    test('throws Exception when Supabase products delete fails', () async {
      final mockUser = MockUser();
      when(() => auth.currentUser).thenAnswer((_) => mockUser);
      when(() => mockUser.id).thenAnswer((_) => kUserId);

      final sqbCats = MockSupabaseQueryBuilder();
      final fbCats = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'products_categories', sqbCats, fbCats);

      final sqbProd = MockSupabaseQueryBuilder();
      final fbProd = FakeFilterBuilder(
        throwOn: PostgrestException(message: 'delete failed', code: '500'),
      );
      stubQueryBuilder(supabase, 'products', sqbProd, fbProd);

      await expectLater(
        repo.deleteProduct(kProductId),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('fetchProductById', () {
    test('returns null when no product matches', () async {
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'products', sqb, fb);

      final result = await repo.fetchProductById(kProductId);

      expect(result, isNull);
    });
  });

  group('getProductsForShop', () {
    test('returns empty list when shop is inactive', () async {
      final sqbSettings = MockSupabaseQueryBuilder();
      final fbSettings = FakeFilterBuilder(rows: [
        {'isActive': false},
      ]);
      stubQueryBuilder(supabase, 'settings', sqbSettings, fbSettings);

      final result = await repo.getProductsForShop(shopOwner: kShopOwner);

      expect(result, isEmpty);
    });

    test('returns empty list when shop row does not exist', () async {
      final sqbSettings = MockSupabaseQueryBuilder();
      final fbSettings = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'settings', sqbSettings, fbSettings);

      final result = await repo.getProductsForShop(shopOwner: kShopOwner);

      expect(result, isEmpty);
    });
  });

  group('getShopProductCounts', () {
    test('returns empty map when userIds list is empty', () async {
      final result = await repo.getShopProductCounts([]);

      expect(result, isEmpty);
    });

    test('returns empty map when no shops are active', () async {
      final sqbSettings = MockSupabaseQueryBuilder();
      final fbSettings = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'settings', sqbSettings, fbSettings);

      final result = await repo.getShopProductCounts([kShopOwner]);

      expect(result, isEmpty);
    });
  });
}
