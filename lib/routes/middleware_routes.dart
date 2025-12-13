import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:easyriz/init_dependencies.dart';
class MiddlewareRoutes extends GetMiddleware {
  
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
