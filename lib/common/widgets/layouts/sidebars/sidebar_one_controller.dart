import 'package:easyriz/utils/device/device_utility.dart';
import 'package:get/get.dart';
import 'package:easyriz/routes/base_routes.dart';

class SidebarOneController extends GetxController {
  final activeItem = BaseRoutes.dashboard.obs;
  final hoverItem  = ''.obs;

  void changeActiveItem(String route) => activeItem.value = route;

  void changeHoverItem(String route) {
    if(!isActive(route)) {
      hoverItem.value = route;
    }
  }

  bool isActive(String route) => activeItem.value == route;
  bool isHover(String route) => hoverItem.value == route;

  void menuOnTap(String route ) {
    if (!isActive(route)) {
      changeActiveItem(route);

      if(EasyRDeviceUtils.isMobileScreen(Get.context!)) Get.back();

      Get.toNamed(route);
    }
  }
}