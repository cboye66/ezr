import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/routes/pages_routes.dart';

import 'utils/constants/colors.dart';
import 'utils/constants/text_strings.dart';
import 'utils/theme/theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: EasyRTexts.appName,
      themeMode: ThemeMode.light,
      theme: EasyRAppTheme.lightTheme,
      darkTheme: EasyRAppTheme.darkTheme,
      getPages: PagesRoutes.pages,
      debugShowCheckedModeBanner: false,
      initialRoute: BaseRoutes.landing,
      unknownRoute: GetPage(name: '/code-404', page: () => const Scaffold(body: Center(child: Text('Where do we go from here')))),
      home: const Scaffold(
        backgroundColor: EasyRColors.primary,
        body: Text("Home"),
      ),
    );
  }
}
