import 'package:carousel_slider/carousel_slider.dart';
import 'package:easyriz/features/frontshop/controllers/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../common/widgets/containers/circular_container.dart';
import '../../../../../common/widgets/images/t_rounded_image.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/enums.dart';
import '../../../../../utils/constants/sizes.dart';

class EasyRPromoSlider extends StatelessWidget {
  const EasyRPromoSlider({
    super.key, required this.banners,
  });

  final List<String> banners;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            viewportFraction: 1,
            onPageChanged: (index, _) => controller.updatePageIndicator(index)
          ),
          items: banners.map((url) => EasyRoundedImage(image: url, imageType: ImageType.asset, width: double.infinity,)).toList(),
        ),
        const SizedBox(height: EasyRSizes.spaceBtwItems),
        Center(
          child: Obx(
            () => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (int i = 0; i < banners.length; i++)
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
}
