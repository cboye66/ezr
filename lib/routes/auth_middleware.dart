import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:easyriz/init_dependencies.dart';

class AuthViewerMiddleware extends GetMiddleware {
  @override
  int? get priority => 1;

  @override
  RouteSettings? redirect(String? route) {
    final authBloc = sl<AuthBloc>();

    if (authBloc.state is AuthLoading) {
      return const RouteSettings(name: BaseRoutes.splash);
    }

    if (authBloc.state is AuthSuccess) {
      return null;
    } else {
      return const RouteSettings(name: BaseRoutes.login);
    }
  }
}

class AuthMiddleware extends GetMiddleware {
  @override
  int? get priority => 1;

  @override
  RouteSettings? redirect(String? route) {
    final authBloc = sl<AuthBloc>();

    if (authBloc.state is AuthSuccess) {
      final controller = SettingsController.instance;

      // Settings not loaded yet — hold at splash until SettingsController
      // completes. Silently allowing the route would let any authenticated
      // user reach admin-only screens during the brief loading window.
      if (controller.settings.value.userId.isEmpty) {
        return const RouteSettings(name: BaseRoutes.splash);
      }

      final userRole = controller.settings.value.userRole;

      // Settings loaded but role is empty/null — treat same as not-loaded;
      // go to splash rather than wrongly redirecting to shopper home.
      if (userRole == null || userRole.isEmpty) {
        return const RouteSettings(name: BaseRoutes.splash);
      }

      final role = UserRole.fromString(userRole);

      if (role.canAccessDashboard) {
        return null;
      }

      // Viewers may access their own shopper routes
      const shopperRoutes = {
        '/addresses', '/cart-items', '/checkout', '/user-orders', '/update-password',
        '/user-order-details', '/notifications',
      };
      if (shopperRoutes.contains(route)) {
        return null;
      }

      return const RouteSettings(name: BaseRoutes.appHome);
    } else {
      return const RouteSettings(name: BaseRoutes.login);
    }
  }
}
