import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/shop/presentation/screens/banner/create_banner/responsive_screens/create_banner_desktop.dart';
import 'package:flutter/material.dart';

class CreateBannerScreen extends StatelessWidget {
  const CreateBannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EasyResponsiveTemplate(
      desktop: CreateBannerDesktopScreen(),
      mobile: CreateBannerDesktopScreen(),
      tablet: CreateBannerDesktopScreen(),
    );
  }
}
