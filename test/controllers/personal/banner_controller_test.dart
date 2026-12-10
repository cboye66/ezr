import 'package:easyriz/data/repositories/banners/banners_repository.dart';
import 'package:easyriz/features/shop/controllers/banner/banner_controller.dart';
import 'package:easyriz/features/shop/models/Banners/banner_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';

import 'personal_support.dart';

class MockBannerRepo extends GetxController with Mock implements BannerRepository {}

BannerModel banner(String target, {String? id}) =>
    BannerModel(id: id, userId: 'u', imageUrl: '', targetScreen: target);

void main() {
  late MockBannerRepo repo;
  late BannerController controller;

  setUp(() async {
    await setUpPersonalDeps();
    repo = putRepo<BannerRepository>(MockBannerRepo()) as MockBannerRepo;
    controller = BannerController();
  });

  tearDown(tearDownPersonalDeps);

  group('formatRoute', () {
    test('strips the leading slash and capitalises', () {
      expect(controller.formatRoute('/cart'), 'Cart');
    });

    test('empty route yields empty string', () {
      expect(controller.formatRoute(''), '');
    });

    test('lone slash throws (substring is empty)', () {
      expect(() => controller.formatRoute('/'), throwsRangeError);
    });
  });

  test('containsSearchQuery matches targetScreen case-insensitively', () {
    expect(controller.containsSearchQuery(banner('/Wishlist'), 'wish'), isTrue);
    expect(controller.containsSearchQuery(banner('/Wishlist'), 'cart'), isFalse);
  });

  test('deleteItem falls back to an empty id for unsaved banners', () async {
    when(() => repo.deleteBanner(any())).thenAnswer((_) async {});
    await controller.deleteItem(banner('/x'));
    verify(() => repo.deleteBanner('')).called(1);
  });

  test('fetchItems delegates to getAllBanners', () async {
    when(() => repo.getAllBanners()).thenAnswer((_) async => [banner('/a', id: '1')]);
    expect((await controller.fetchItems()).single.id, '1');
  });
}
