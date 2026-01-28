import 'package:carousel_slider/carousel_slider.dart';
import 'package:easyriz/common/widgets/shimmers/shimmer.dart';
import 'package:easyriz/features/frontshop/controllers/banner_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../common/widgets/containers/circular_container.dart';
import '../../../../../common/widgets/images/t_rounded_image.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/enums.dart';
import '../../../../../utils/constants/sizes.dart';

class EasyRPromoSlider extends StatelessWidget {
  const EasyRPromoSlider({
    super.key
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FrontBannerController());
    return Obx(
      () {
        if (controller.isLoading.value) return const EasyRShimmerEffect(width: double.infinity, height: 190);

        if (controller.activeBanners.isEmpty) return const Center(child: Text('No data found'),);
        return Column(
          children: [
            CarouselSlider(
              options: CarouselOptions(
                viewportFraction: 1,
                onPageChanged: (index, _) => controller.updatePageIndicator(index)
              ),
              items: controller.activeBanners.map(
                (banner) => EasyRoundedImage(
                  image: banner.imageUrl, 
                  imageType: ImageType.network, 
                  width: double.infinity,
                  onTap: () => Get.toNamed(banner.targetScreen),
                )
              ).toList(),
            ),
            const SizedBox(height: EasyRSizes.spaceBtwItems),
            Center(
              child: Obx(
                () => Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (int i = 0; i < controller.activeBanners.length; i++)
                      EasyRCircularContainer(
                        width: 20,
                        height: 4,
                        backgroundColor: controller.carouselCurrentIndex.value == i
                            ? EasyRColors.primary
                            : EasyRColors.darkGrey,
                        margin: const EdgeInsets.only(right: EasyRSizes.sm),
                      ),
                  ],
                ),
              ),
            )
          ],
        );
      }
    );
  }
}
