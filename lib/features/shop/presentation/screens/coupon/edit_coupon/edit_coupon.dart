import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/shop/models/coupon_model.dart';
import 'package:easyriz/features/shop/presentation/screens/coupon/edit_coupon/responsive_screens/edit_coupon_desktop.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditCouponScreen extends StatelessWidget {
  const EditCouponScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final coupon = Get.arguments as CouponModel;
    return EResponsiveTemplate2(
      desktop: EditCouponDesktopScreen(coupon: coupon),
      mobile: EditCouponDesktopScreen(coupon: coupon),
    );
  }
}
