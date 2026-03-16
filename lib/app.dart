import 'package:easyriz/common/core/cubits/app_user/app_user_cubit.dart';
import 'package:easyriz/common/widgets/containers/dcontainers.dart';
import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/auth/presentation/pages/login/login.dart';
import 'package:easyriz/common/widgets/layouts/botton_navigation_menu.dart';
import 'package:easyriz/features/authentication/screens/onboarding/onboarding.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'l10n/app_localizations.dart';
import 'package:easyriz/routes/pages_routes.dart';
import 'utils/constants/text_strings.dart';
import 'utils/theme/theme.dart';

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
      //locale: const Locale('fr'),
      theme: EasyRAppTheme.lightTheme,
      darkTheme: EasyRAppTheme.darkTheme,
      getPages: PagesRoutes.pages,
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

class CarLand extends StatelessWidget {
  const CarLand({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate(
        desktop: DesktopCool(), tablet: TabletCool(), mobile: MobileCool());
  }
}

class DesktopCool extends StatelessWidget {
  const DesktopCool({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Padding(
          padding: EdgeInsets.all(EasyRSizes.sm),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                  child: DContainers(
                      childGet: Text('Box 1'), colorA: Colors.yellow)),
              SizedBox(width: 10, height: 10),
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    DContainers(
                        childGet: Text('Box 2'),
                        colorA: Colors.red,
                        height: 225),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                            child: DContainers(
                                childGet: Text('Box 3'),
                                colorA: Colors.orange,
                                height: 210)),
                        SizedBox(width: 10),
                        Expanded(
                            child: DContainers(
                                childGet: Text('Box 4'),
                                colorA: Colors.green,
                                height: 210)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.all(EasyRSizes.sm),
          child: Row(
            children: [
              Expanded(
                  flex: 2,
                  child: DContainers(
                      childGet: Text('Box 5'),
                      colorA: Colors.pink,
                      height: 215)),
              SizedBox(width: 10),
              Expanded(
                  child: DContainers(
                      childGet: Text('Box 6'),
                      colorA: Colors.amber,
                      height: 215)),
            ],
          ),
        ),
      ],
    );
  }
}

class TabletCool extends StatelessWidget {
  const TabletCool({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(EasyRSizes.sm),
      child: Column(
        children: [
          DContainers(childGet: Text('Box 1'), colorA: Colors.yellow),
          SizedBox(height: 15),
          DContainers(childGet: Text('Box 2'), colorA: Colors.red, height: 225),
          SizedBox(height: 15),
          Row(children: [
            Expanded(
                child: DContainers(
                    childGet: Text('Box 3'),
                    colorA: Colors.orange,
                    height: 210)),
            SizedBox(width: 15),
            Expanded(
                child: DContainers(
                    childGet: Text('Box 4'),
                    colorA: Colors.green,
                    height: 210)),
          ]),
          SizedBox(height: 15),
          DContainers(
              childGet: Text('Box 5'), colorA: Colors.pink, height: 215),
          SizedBox(height: 15),
          DContainers(
              childGet: Text('Box 6'), colorA: Colors.amber, height: 215),
        ],
      ),
    );
  }
}

class MobileCool extends StatelessWidget {
  const MobileCool({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(EasyRSizes.sm),
      child: Column(
        children: [
          DContainers(childGet: Text('Box 1'), colorA: Colors.yellow),
          SizedBox(height: 15),
          DContainers(childGet: Text('Box 2'), colorA: Colors.red, height: 225),
          SizedBox(height: 15),
          DContainers(
              childGet: Text('Box 3'), colorA: Colors.orange, height: 210),
          SizedBox(height: 15),
          DContainers(
              childGet: Text('Box 4'), colorA: Colors.green, height: 210),
          SizedBox(height: 15),
          DContainers(
              childGet: Text('Box 5'), colorA: Colors.pink, height: 215),
          SizedBox(height: 15),
          DContainers(
              childGet: Text('Box 6'), colorA: Colors.amber, height: 215),
        ],
      ),
    );
  }
}
