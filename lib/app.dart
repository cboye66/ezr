import 'package:easyriz/features/authentication/screens/preferences/preferences_screen.dart';
import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/data/repositories/notification/notification_repository.dart';
import 'package:easyriz/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:easyriz/features/auth/presentation/pages/biometric/biometric_prompt_screen.dart';
import 'package:easyriz/features/auth/presentation/pages/login/login.dart';
import 'package:easyriz/common/widgets/layouts/botton_navigation_menu.dart';
import 'package:easyriz/common/widgets/layouts/install_app_banner.dart';
import 'package:easyriz/features/authentication/screens/onboarding/onboarding.dart';
import 'package:easyriz/features/frontpersonalization/controllers/notification_controller.dart';
import 'package:easyriz/features/frontshop/controllers/deep_link_controller.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'l10n/app_localizations.dart';
import 'utils/localization/lns_localizations.dart';
import 'package:easyriz/routes/pages_routes.dart';
import 'utils/constants/text_strings.dart';
import 'utils/theme/theme.dart';

class _AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(NotificationRepository(), permanent: true);
    Get.put(NotificationController(), permanent: true);
    Get.put(DeepLinkController(), permanent: true);
  }
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final GetStorage deviceStorage = sl();

    // Initialize first-install flags once at startup, outside the builder.
    deviceStorage.writeIfNull('ShouldShowOnboarding', true);
    deviceStorage.writeIfNull('ShouldPickPreferences', true);

    return GetMaterialApp(
      localizationsDelegates: [
        LnsLocalizationsDelegate.delegate,
        ...AppLocalizations.localizationsDelegates,
      ],
      supportedLocales: [
        const Locale('lns'),
        ...AppLocalizations.supportedLocales,
      ],
      title: EasyRTexts.appName,
      themeMode: ThemeMode.light,
      locale: Get.deviceLocale,
      theme: EasyRAppTheme.lightTheme,
      darkTheme: EasyRAppTheme.darkTheme,
      getPages: PagesRoutes.pages,
      initialBinding: _AppBinding(),
      debugShowCheckedModeBanner: false,
      builder: (context, child) => InstallAppBanner(child: child ?? const SizedBox.shrink()),
      initialRoute: BaseRoutes.appHome,
      unknownRoute: GetPage(name: '/code-404', page: () => const Route404Error()),

      home: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          if (state is AuthSuccess) {
            return const BottomNavigationMenu();
          }
          if (state is AuthBiometricRequired) {
            return BiometricPromptScreen(user: state.user);
          }
          if (state is AuthLoading) {
            return const Scaffold(body: Center(child: CircularProgressIndicator()));
          }
          // AuthInitial / AuthFailure — show onboarding or login.
          if (deviceStorage.read('ShouldShowOnboarding') == true) {
            deviceStorage.write('ShouldShowOnboarding', false);
            return const OnboardingScreen();
          }
          if (deviceStorage.read('ShouldPickPreferences') == true) {
            deviceStorage.write('ShouldPickPreferences', false);
            return const PreferencesScreen();
          }
          return const LoginScreen();
        }
      )
    );
  }
}

class Route404Error extends StatelessWidget {
  const Route404Error({super.key});

  @override
  Widget build(BuildContext context) {
    return EResponsiveTemplate2(
        desktop: Scaffold(
            body: Center(child: Text(AppLocalizations.of(context)!.code404))));
  }
}
