import 'package:easyriz/features/frontshop/controllers/review_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../utils/constants/sizes.dart';

class EasyRatingAndShare extends StatelessWidget {
  const EasyRatingAndShare({
    super.key,
    required this.productId,
  });

  final String productId;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ReviewController());
    // Load reviews lazily; if already loaded for this product they're cached in controller
    controller.loadReviews(productId);

    return Obx(() => Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const Icon(Iconsax.star5, color: Colors.amber, size: 24),
            const SizedBox(width: EasyRSizes.spaceBtwItems / 2),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: controller.averageRating.toStringAsFixed(1),
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  TextSpan(text: ' (${controller.reviews.length})'),
                ],
              ),
            ),
          ],
        ),
        IconButton(
          onPressed: () => SharePlus.instance.share(ShareParams(
            text: 'Check out this product on EasyRiz!\nhttps://easyriz.com/product/$productId',
            subject: 'EasyRiz Product',
          )),
          icon: const Icon(Iconsax.share, size: EasyRSizes.iconMd),
        ),
      ],
    ));
  }
}
