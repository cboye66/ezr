import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/shop/presentation/screens/coupon/all_coupons/responsive_screens/coupons_desktop.dart';
import 'package:flutter/material.dart';

class CouponsScreen extends StatelessWidget {
  const CouponsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate(
      desktop: CouponsDesktopScreen(),
      tablet: CouponsDesktopScreen(),
      mobile: CouponsDesktopScreen(),
    );
  }
}
