import 'package:easyriz/features/shop/presentation/screens/banner/edit_banner/responsive_screen/edit_banner_desktop.dart';
import 'package:easyriz/features/shop/presentation/screens/banner/edit_banner/responsive_screen/edit_banner_mobile.dart';
import 'package:easyriz/features/shop/presentation/screens/banner/edit_banner/responsive_screen/edit_banner_tablet.dart';
import 'package:flutter/material.dart';
import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:get/get.dart';

class EditBannerScreen extends StatelessWidget {
  const EditBannerScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final banner = Get.arguments;
    
    return EResponsiveTemplate2(
      desktop: EditBannerDesktopScreen(banner: banner,),
      tablet: EditBannerTabletScreen(banner: banner,),
      mobile: EditBannerMobileScreen(banner: banner,),
    );
  }
}
