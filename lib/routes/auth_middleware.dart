import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:easyriz/init_dependencies.dart';
class AuthViewerMiddleware extends GetMiddleware {
  
  @override
  RouteSettings? redirect(String? route) {
    final authBloc = sl<AuthBloc>();

    if(authBloc.state is AuthSuccess) {
      return null; // User is authenticated, proceed to the requested route
    } else {
      return const RouteSettings(name: BaseRoutes.login); // Redirect to login if not authenticated
    }
  }
}

class AuthMiddleware extends GetMiddleware {
  
  @override
  RouteSettings? redirect(String? route) {
    final authBloc = sl<AuthBloc>();
    final controller = Get.put(SettingsController());

    if(authBloc.state is AuthSuccess) {
      if(controller.settings.value.userRole!.isNotEmpty && controller.settings.value.userRole != 'viewer') {
        return null; // User is authenticated, proceed to the requested route
      }
      return const RouteSettings(name: BaseRoutes.appHome);
    } else {
      return const RouteSettings(name: BaseRoutes.login); // Redirect to login if not authenticated
    }
  }
} 
