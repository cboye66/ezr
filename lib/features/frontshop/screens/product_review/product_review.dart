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

    final isDesktop = MediaQuery.of(context).size.width >= EasyRSizes.desktopScreenSize;

    return Scaffold(
      appBar: EasyRAppBar(
        title: Text(AppLocalizations.of(context)!.nFrontshop('reviewsAndRatings')),
        showBackArrow: true,
      ),
      body: isDesktop
          ? _DesktopReviewLayout(controller: controller, productId: productId)
          : _MobileReviewLayout(controller: controller, productId: productId),
    );
  }
}

class _RatingSummary extends StatelessWidget {
  const _RatingSummary({required this.controller, required this.productId});
  final ReviewController controller;
  final String productId;

  @override
  Widget build(BuildContext context) {
    final avg = controller.averageRating;
    final breakdown = controller.ratingBreakdown;
    final reviews = controller.reviews;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppLocalizations.of(context)!.nFrontshop('ratingsFromVerifiedPurchases')),
        const SizedBox(height: EasyRSizes.spaceBtwItems),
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
        if (controller.hasPurchasedProduct.value)
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () async {
                final orderIds = await controller.purchasedOrderIds(productId);
                if (!context.mounted) return;
                if (orderIds.isEmpty) return;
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
      ],
    );
  }
}

class _ReviewsList extends StatelessWidget {
  const _ReviewsList({required this.controller});
  final ReviewController controller;

  @override
  Widget build(BuildContext context) {
    if (controller.isLoading.value) return const Center(child: CircularProgressIndicator());
    if (controller.reviews.isEmpty) {
      return Center(
        child: Text(
          AppLocalizations.of(context)!.nFrontshop('noReviewsYet'),
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      );
    }
    return EasyRProductReviews(reviews: controller.reviews);
  }
}

class _MobileReviewLayout extends StatelessWidget {
  const _MobileReviewLayout({required this.controller, required this.productId});
  final ReviewController controller;
  final String productId;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
        child: Obx(() => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _RatingSummary(controller: controller, productId: productId),
            const SizedBox(height: EasyRSizes.spaceBtwSections),
            _ReviewsList(controller: controller),
          ],
        )),
      ),
    );
  }
}

class _DesktopReviewLayout extends StatelessWidget {
  const _DesktopReviewLayout({required this.controller, required this.productId});
  final ReviewController controller;
  final String productId;

  @override
  Widget build(BuildContext context) {
    return Obx(() => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 340,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
            child: _RatingSummary(controller: controller, productId: productId),
          ),
        ),
        const VerticalDivider(width: 1),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
            child: _ReviewsList(controller: controller),
          ),
        ),
      ],
    ));
  }
}
