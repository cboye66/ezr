import 'dart:convert';

import 'package:easyriz/data/repositories/product/product_repository.dart';
import 'package:easyriz/features/frontshop/controllers/favourite_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/test_fixtures.dart';
import 'front_test_support.dart';

class MockProductRepo extends Mock implements ProductRepository {}

void main() {
  setUp(setUpFront);
  tearDown(tearDownFront);

  test('loadFavourites restores persisted favourites', () async {
    await frontStorage.writeData<String>('favourites', jsonEncode({'a': true, 'b': true}));
    final c = FavouritesController();

    await c.loadFavourites();

    expect(c.favourites.keys, containsAll(['a', 'b']));
    expect(c.isFavourite('a'), true);
    expect(c.isFavourite('zzz'), false);
  });

  test('loadFavourites with empty storage keeps favourites empty', () async {
    final c = FavouritesController();
    await c.loadFavourites();
    expect(c.favourites, isEmpty);
  });

  testWidgets('toggleFavouriteStatus adds, persists and removes', (tester) async {
    await pumpGetApp(tester);
    final c = FavouritesController();

    c.toggleFavouriteStatus('p1');
    expect(c.isFavourite('p1'), true);
    expect(jsonDecode(frontStorage.readData<String>('favourites')!), {'p1': true});

    c.toggleFavouriteStatus('p1');
    expect(c.isFavourite('p1'), false);
    expect(jsonDecode(frontStorage.readData<String>('favourites')!), isEmpty);
    await drainSnackbars(tester);
  });

  test('favouriteProducts queries repository with saved ids and currency', () async {
    final repo = putMockRepo<ProductRepository>(MockProductRepo()) as MockProductRepo;
    when(() => repo.getFavouritesProducts(['a', 'b'], currency: 'FCFA'))
        .thenAnswer((_) async => [TestFixtures.simpleProduct()]);
    final c = FavouritesController();
    c.favourites.addAll({'a': true, 'b': true});

    expect(await c.favouriteProducts(), hasLength(1));
  });
}
