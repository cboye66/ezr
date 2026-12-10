import 'package:easyriz/data/repositories/banners/banners_repository.dart';
import 'package:easyriz/features/frontshop/controllers/banner_controller.dart';
import 'package:easyriz/features/shop/models/Banners/banner_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';

import 'front_test_support.dart';

class MockBannerRepo extends Mock implements BannerRepository {}

BannerModel banner(String id, bool active) =>
    BannerModel(id: id, userId: 'u', imageUrl: '', targetScreen: '/', active: active);

void main() {
  late MockBannerRepo repo;
  late FrontBannerController c;

  setUp(() async {
    await setUpFront();
    repo = putMockRepo<BannerRepository>(MockBannerRepo()) as MockBannerRepo;
    c = FrontBannerController();
  });

  tearDown(tearDownFront);

  test('fetchBanners exposes only active banners', () async {
    when(() => repo.getAllFrontBanners()).thenAnswer((_) async => [banner('a', true), banner('b', false)]);

    c.fetchBanners();
    await settle();

    expect(c.allBanners.length, 2);
    expect(c.activeBanners.map((b) => b.id), ['a']);
    expect(c.isLoading.value, false);
  });

  test('fetchBanners reuses already loaded banners', () async {
    c.allBanners.add(banner('x', true));

    c.fetchBanners();
    await settle();

    verifyNever(() => repo.getAllFrontBanners());
    expect(c.activeBanners.single.id, 'x');
  });

  test('updatePageIndicator stores index', () {
    c.updatePageIndicator(3);
    expect(c.carouselCurrentIndex.value, 3);
  });

  testWidgets('fetchBanners resets isLoading when repository fails', (tester) async {
    await pumpGetApp(tester);
    when(() => repo.getAllFrontBanners()).thenThrow(Exception('x'));

    c.fetchBanners();
    await tester.pump(const Duration(milliseconds: 50));

    expect(c.isLoading.value, false);
    expect(c.activeBanners, isEmpty);
    await drainSnackbars(tester);
  });
}
