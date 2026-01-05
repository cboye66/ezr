import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/shop/presentation/screens/banner/all_banners/responsive_screens/banner_desktop.dart';
import 'package:easyriz/features/shop/presentation/screens/banner/all_banners/responsive_screens/banner_mobile.dart';
import 'package:easyriz/features/shop/presentation/screens/banner/all_banners/responsive_screens/banner_tablet.dart';
import 'package:flutter/material.dart';

class BannerScreen extends StatelessWidget {
  const BannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate2(
      desktop: BannerDesktopScreen(),
      tablet: BannerTabletScreen(),
      mobile: BannerMobileScreen(),
    );
  }
}
