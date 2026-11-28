import 'package:easyriz/common/core/cubits/app_user/app_user_cubit.dart';
import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/data/repositories/notification/notification_repository.dart';
import 'package:easyriz/features/auth/presentation/pages/login/login.dart';
import 'package:easyriz/common/widgets/layouts/botton_navigation_menu.dart';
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

    // Initialize onboarding preference
    deviceStorage.writeIfNull('ShouldShowOnboarding', true);

    return GetMaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      title: EasyRTexts.appName,
      themeMode: ThemeMode.light,
      locale: Get.deviceLocale,
      theme: EasyRAppTheme.lightTheme,
      darkTheme: EasyRAppTheme.darkTheme,
      getPages: PagesRoutes.pages,
      initialBinding: _AppBinding(),
      debugShowCheckedModeBanner: false,
      initialRoute: BaseRoutes.appHome,
      unknownRoute: GetPage(name: '/code-404', page: () => const Route404Error()),

      home: BlocSelector<AppUserCubit, AppUserState, bool>(
        selector: (state) {
          return state is AppUserLoggedIn;
        },
        builder: (context, isLoggedIn) {
          if(isLoggedIn) {
            return const BottomNavigationMenu();
          }
          deviceStorage.writeIfNull('ShouldShowOnboarding', true);
          if(deviceStorage.read('ShouldShowOnboarding')) {
            deviceStorage.write('ShouldShowOnboarding', false);
            return const OnboardingScreen();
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
