import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/features/frontshop/screens/product_review/widgets/product_reviews.dart';
import 'package:easyriz/features/frontshop/screens/product_review/widgets/rating_progress_indicator.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import '../../../../common/widgets/products/rating/rating_indicator.dart';

class EasyRProductReviewScreen extends StatelessWidget {
  const EasyRProductReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// -- app bar
      appBar: EasyRAppBar(
        title:
            Text(AppLocalizations.of(context)!.nFrontshop('reviewsAndRatings')),
        showBackArrow: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                  "Ratings and review are verified and are from people who use the same type of device that you use"),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              const EasyROverallProductRating(),

              const EasyRatingBarIndicator(rating: 3.5),
              Text(
                '12,661',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: EasyRSizes.spaceBtwSections),

              /// Reviews List

              const EasyRProductReviews()
            ],
          ),
        ),
      ),
    );
  }
}
