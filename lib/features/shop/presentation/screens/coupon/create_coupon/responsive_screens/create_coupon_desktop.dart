import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/features/shop/presentation/screens/coupon/create_coupon/widgets/create_coupon_form.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class CreateCouponDesktopScreen extends StatelessWidget {
  const CreateCouponDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          EasyRBreadcrumbsWithHeader(
            returnToPreviousScreen: true,
            heading: 'Create Coupon',
            breadcrumbItems: [BaseRoutes.coupons, 'Create Coupon'],
          ),
          const SizedBox(height: EasyRSizes.spaceBtwSections),
          const CreateCouponForm(),
        ]),
      ),
    );
  }
}
