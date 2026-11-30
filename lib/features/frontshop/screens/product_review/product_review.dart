import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/features/frontshop/controllers/review_controller.dart';
import 'package:easyriz/features/frontshop/screens/product_review/widgets/product_reviews.dart';
import 'package:easyriz/features/frontshop/screens/product_review/widgets/progress_indicator_and_rating.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../common/widgets/products/rating/rating_indicator.dart';

class EasyRProductReviewScreen extends StatelessWidget {
  const EasyRProductReviewScreen({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ReviewController());
    controller.loadReviews(productId);
    controller.checkHasPurchased(productId);

    return Scaffold(
      appBar: EasyRAppBar(
        title: Text(AppLocalizations.of(context)!.nFrontshop('reviewsAndRatings')),
        showBackArrow: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Obx(() {
            final reviews = controller.reviews;
            final avg = controller.averageRating;
            final breakdown = controller.ratingBreakdown;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppLocalizations.of(context)!.nFrontshop('ratingsFromVerifiedPurchases')),
                const SizedBox(height: EasyRSizes.spaceBtwItems),

                // Overall rating
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Text(
                        avg.toStringAsFixed(1),
                        style: Theme.of(context).textTheme.displayLarge,
                      ),
                    ),
                    Expanded(
                      flex: 7,
                      child: Column(
                        children: [5, 4, 3, 2, 1].map((star) =>
                          EasyRRatingProgressIndicator(
                            text: '$star',
                            value: (breakdown[star] ?? 0).toDouble(),
                          ),
                        ).toList(),
                      ),
                    ),
                  ],
                ),

                EasyRatingBarIndicator(rating: avg),
                Text('${reviews.length}', style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(height: EasyRSizes.spaceBtwSections),

                // Write a review button (gated by purchase)
                if (controller.hasPurchasedProduct.value)
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () async {
                        final orderIds = await controller.purchasedOrderIds(productId);
                        if (!context.mounted) return;
                        if (orderIds.isEmpty) return;
                        // If multiple orders, use the first one (could be enhanced with a picker)
                        final orderId = orderIds.first;
                        final alreadyReviewed = await controller.hasReviewed(productId, orderId);
                        if (!context.mounted) return;
                        if (alreadyReviewed) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(AppLocalizations.of(context)!.nFrontshop('alreadyReviewed'))),
                          );
                          return;
                        }
                        controller.showReviewForm(context, productId: productId, orderId: orderId);
                      },
                      child: Text(AppLocalizations.of(context)!.nFrontshop('writeReview')),
                    ),
                  ),

                const SizedBox(height: EasyRSizes.spaceBtwSections),

                // Reviews list
                if (controller.isLoading.value)
                  const Center(child: CircularProgressIndicator())
                else if (reviews.isEmpty)
                  Center(
                    child: Text(
                      AppLocalizations.of(context)!.nFrontshop('noReviewsYet'),
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  )
                else
                  EasyRProductReviews(reviews: reviews),
              ],
            );
          }),
        ),
      ),
    );
  }
}
