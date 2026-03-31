import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/popups/loaders.dart';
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

    // If still checking auth, redirect to splash
    if (authBloc.state is AuthLoading) {
      return const RouteSettings(name: BaseRoutes.splash);
    }

    if (authBloc.state is AuthSuccess) {
      return null; // User is authenticated, proceed to the requested route
    } else {
      return const RouteSettings(
          name: BaseRoutes.login); // Redirect to login if not authenticated
    }
  }
}

class AuthMiddleware extends GetMiddleware {
  @override
  int? get priority => 1;

  @override
  RouteSettings? redirect(String? route) {
    final authBloc = sl<AuthBloc>();

    // If still checking auth, redirect to splash
    // if (authBloc.state is AuthLoading) {
    //   return const RouteSettings(name: BaseRoutes.splash);
    // }

    if(authBloc.state is AuthSuccess) {
 
      //SettingsController controller =  sl<SettingsController>();
      SettingsController controller = SettingsController.instance;
      //controller.onInit();

      controller = controller.settings.value.userRole != null ? controller : Get.put(SettingsController());

      if(controller.settings.value.userRole!.isNotEmpty && controller.settings.value.userRole != 'viewer') {
        return null; // User is authenticated, proceed to the requested route
      }

      // If the user is a viewer, restrict access to certain routes even if authenticated
      if(['/addresses', '/cart-items', '/checkout', '/user-orders', '/update-password'].contains(route)) {
        return null;
      }
      return const RouteSettings(name: BaseRoutes.appHome);
    } else {
      return const RouteSettings(name: BaseRoutes.login); // Redirect to login if not authenticated
    }
  }
}
