import 'package:easyriz/features/frontshop/models/review_model.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/formatters/formatter.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:readmore/readmore.dart';

class EasyRProductReviews extends StatelessWidget {
  const EasyRProductReviews({super.key, required this.reviews});

  final List<ReviewModel> reviews;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Reviews (${reviews.length})',
            style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: EasyRSizes.spaceBtwItems),
        ...reviews.map((r) => EasyRUserReviewCard(review: r)),
      ],
    );
  }
}

class EasyRUserReviewCard extends StatelessWidget {
  const EasyRUserReviewCard({super.key, required this.review});

  final ReviewModel review;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundImage: review.profileImage != null
                      ? NetworkImage(review.profileImage!)
                      : null,
                  child: review.profileImage == null
                      ? const Icon(Icons.person)
                      : null,
                ),
                const SizedBox(width: EasyRSizes.spaceBtwItems),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.username ?? 'Anonymous',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      review.createdAt != null
                          ? EasyRFormatter.formatDate(review.createdAt)
                          : '',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: EasyRSizes.spaceBtwItems / 2),

        // Star rating
        Row(
          children: List.generate(5, (i) => Icon(
            i < review.rating ? Iconsax.star : Iconsax.star,
            color: i < review.rating ? EasyRColors.primary : EasyRColors.grey,
            size: 20,
          )),
        ),
        const SizedBox(height: EasyRSizes.spaceBtwItems / 2),

        // Review text
        if (review.comment != null && review.comment!.isNotEmpty)
          ReadMoreText(
            review.comment!,
            trimLines: 2,
            trimMode: TrimMode.Line,
            trimExpandedText: AppLocalizations.of(context)!.nFrontshop('showLess'),
            trimCollapsedText: AppLocalizations.of(context)!.nFrontshop('readMore'),
            moreStyle: const TextStyle(
                fontSize: 14, fontWeight: FontWeight.bold, color: EasyRColors.primary),
            lessStyle: const TextStyle(
                fontSize: 14, fontWeight: FontWeight.bold, color: EasyRColors.primary),
          ),

        // Shop reply
        if (review.replyText != null && review.replyText!.isNotEmpty) ...[
          const SizedBox(height: EasyRSizes.spaceBtwItems),
          Container(
            padding: const EdgeInsets.all(EasyRSizes.md),
            decoration: BoxDecoration(
              color: Colors.grey.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(EasyRSizes.borderRadiusMd),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      review.replyBy ?? 'Store',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    Text(
                      review.replyAt != null
                          ? EasyRFormatter.formatDate(review.replyAt)
                          : '',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: EasyRSizes.spaceBtwItems / 2),
                ReadMoreText(
                  review.replyText!,
                  trimLines: 2,
                  trimMode: TrimMode.Line,
                  trimExpandedText: AppLocalizations.of(context)!.nFrontshop('showLess'),
                  trimCollapsedText: AppLocalizations.of(context)!.nFrontshop('readMore'),
                  moreStyle: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.bold, color: EasyRColors.primary),
                  lessStyle: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.bold, color: EasyRColors.primary),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: EasyRSizes.spaceBtwSections),
      ],
    );
  }
}
