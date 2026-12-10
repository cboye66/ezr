import 'package:easyriz/features/frontshop/controllers/home_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

void main() {
  // HomeController has no logic; only verify it can be registered and resolved.
  test('can be registered and resolved through GetX', () {
    Get.put(HomeController());
    expect(HomeController.instance, isA<HomeController>());
    Get.reset();
  });
}
