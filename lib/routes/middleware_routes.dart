import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:easyriz/routes/base_routes.dart';

class MiddlewareRoutes extends GetMiddleware {

  @override
  RouteSettings? redirect(String? route) {
    const isAuthenticated = true;
    return isAuthenticated ? null : const RouteSettings(name: BaseRoutes.landing);
  }

}