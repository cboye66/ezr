import 'package:easyriz/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // If we're already authenticated when splash opens (e.g. middleware redirect
    // during a brief settings-reload window), navigate immediately without
    // waiting for a state-change event.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authBloc = context.read<AuthBloc>();
      if (authBloc.state is AuthSuccess) {
        Get.offAllNamed(BaseRoutes.dashboard);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccess) {
          // User is authenticated, navigate to dashboard
          Get.offAllNamed(BaseRoutes.dashboard);
        } else if (state is AuthInitial || state is AuthFailure) {
          // User is not authenticated, navigate to login
          Get.offAllNamed(BaseRoutes.login);
        }
      },
      child: Scaffold(
        backgroundColor: EasyRColors.primary,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // App logo
              Image.asset(
                EasyRImages.whiteAppLogo,
                width: 200,
                height: 200,
              ),
              const SizedBox(height: EasyRSizes.spaceBtwSections),
              // Loading indicator
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              const Text(
                'Checking authentication...',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

