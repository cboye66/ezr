import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'app.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/common/core/cubits/app_user/app_user_cubit.dart';
import 'package:easyriz/features/auth/presentation/bloc/auth_bloc.dart';

/// Entry point of Flutter App
Future<void> main() async {
  // Ensure that widgets are initialized
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize GetX Local Storage

  // Remove # sign from url
  usePathUrlStrategy();

  // Main App Starts here...
  //runApp(const App());
  await initDependencies();

  runApp(MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => sl<AppUserCubit>()),
      BlocProvider(create: (_) => sl<AuthBloc>()),
    ],
    child: const App(),
  ));

  // runApp(MultiBlocProvider(
  //   providers: [
  //     BlocProvider(create: (_) => sl<AppUserCubit>()),
  //     BlocProvider(create: (context) {
  //       final authBloc = sl<AuthBloc>();
  //       authBloc.add(AppStarted()); // Check for existing session on app start
  //       return authBloc;
  //     })
  //   ],
  //   child: const App(),
  // ));  
}
