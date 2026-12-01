import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/data_table/table_header.dart';
import 'package:easyriz/common/widgets/loaders/animation_loader.dart';
import 'package:easyriz/features/shop/controllers/coupon/coupon_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/coupon/all_coupons/widget/coupon_table.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CouponsDesktopScreen extends StatelessWidget {
  const CouponsDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CouponController());
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const EasyRBreadcrumbsWithHeader(
            heading: 'Coupons',
            breadcrumbItems: ['coupons'],
          ),
          const SizedBox(height: EasyRSizes.spaceBtwSections),
          EasyRoundedContainer(
            child: Column(
              children: [
                EasyRTableHeader(
                  buttonText: 'New Coupon',
                  onPressed: () => Get.toNamed(BaseRoutes.createCoupon),
                  searchTextController: controller.searchTextController,
                  searchOnChanged: (query) => controller.searchQuery(query),
                ),
                const SizedBox(height: EasyRSizes.spaceBtwItems),
                Obx(() {
                  if (controller.isLoading.value) {
                    return EasyRAnimationLoaderWidget(
                      animation: EasyRImages.packageAnimation,
                      text: 'Loading coupons...',
                      height: 200,
                      width: 200,
                    );
                  }
                  return const CouponTable();
                }),
              ],
            ),
          ),
        ]),
      ),
    );
  }
}
