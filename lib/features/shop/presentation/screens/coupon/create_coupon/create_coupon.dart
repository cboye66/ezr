import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/shop/presentation/screens/coupon/create_coupon/responsive_screens/create_coupon_desktop.dart';
import 'package:flutter/material.dart';

class CreateCouponScreen extends StatelessWidget {
  const CreateCouponScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate2(
      desktop: CreateCouponDesktopScreen(),
      mobile: CreateCouponDesktopScreen(),
    );
  }
}
