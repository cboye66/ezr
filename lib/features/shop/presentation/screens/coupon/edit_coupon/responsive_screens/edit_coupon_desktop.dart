import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/features/shop/models/coupon_model.dart';
import 'package:easyriz/features/shop/presentation/screens/coupon/edit_coupon/widgets/edit_coupon_form.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class EditCouponDesktopScreen extends StatelessWidget {
  const EditCouponDesktopScreen({super.key, required this.coupon});
  final CouponModel coupon;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          EasyRBreadcrumbsWithHeader(
            returnToPreviousScreen: true,
            heading: 'Edit Coupon',
            breadcrumbItems: [BaseRoutes.coupons, 'Edit Coupon'],
          ),
          const SizedBox(height: EasyRSizes.spaceBtwSections),
          EditCouponForm(coupon: coupon),
        ]),
      ),
    );
  }
}
