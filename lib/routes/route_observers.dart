import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:easyriz/common/widgets/layouts/sidebars/sidebar_one_controller.dart';
import 'package:easyriz/routes/base_routes.dart';

class RouteObservers extends GetObserver {
  @override
  void didPop(Route<dynamic>? route, Route<dynamic>? previousRoute) {
    final sidebarOneController = Get.put(SidebarOneController());
    
    if(previousRoute != null ) {
      for(var routeName in BaseRoutes.sideBarOneMenuItems) {
        if(previousRoute.settings.name == routeName ) {
          sidebarOneController.activeItem.value = routeName;
        }
      }
    }
  }

  // @override
  // void didPush(Route route?, Route? previousRoute) {
  //   // TODO: implement didPush
  //   super.didPush(route, previousRoute);
  // }
}