import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/frontshop/controllers/review_controller.dart';
import 'package:easyriz/features/frontshop/models/review_model.dart';
import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';

import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/formatters/formatter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:readmore/readmore.dart';

class AdminReviewsScreen extends StatelessWidget {
  const AdminReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate2(
      desktop: _ReviewsDesktop(),
    );
  }
}

class _ReviewsDesktop extends StatelessWidget {
  const _ReviewsDesktop();

  @override
  Widget build(BuildContext context) {
    final reviewController = Get.put(ReviewController());
    final settings = SettingsController.instance.settings.value;
    final businessName = settings.businessName.trim();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      reviewController.reviews.clear();
      reviewController.loadShopReviews(businessName);
    });

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const EasyRBreadcrumbsWithHeader(
                heading: 'Reviews',
                breadcrumbItems: ['reviews'],
              ),
              const SizedBox(height: EasyRSizes.spaceBtwSections),
              Obx(() {
                if (reviewController.isLoading.value) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(EasyRSizes.defaultSpace * 2),
                      child: CircularProgressIndicator(),
                    ),
                  );
                }
                final reviews = reviewController.reviews;
                if (reviews.isEmpty) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(EasyRSizes.defaultSpace * 2),
                      child: Text('No reviews yet.'),
                    ),
                  );
                }
                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: reviews.length,
                  separatorBuilder: (_, __) => const Divider(),
                  itemBuilder: (_, i) => _AdminReviewTile(
                    review: reviews[i],
                    businessName: businessName,
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class _AdminReviewTile extends StatelessWidget {
  const _AdminReviewTile({required this.review, required this.businessName});

  final ReviewModel review;
  final String businessName;

  @override
  Widget build(BuildContext context) {
    final controller = ReviewController.instance;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundImage: review.profileImage != null
                  ? NetworkImage(review.profileImage!)
                  : null,
              child: review.profileImage == null ? const Icon(Icons.person, size: 18) : null,
            ),
            const SizedBox(width: EasyRSizes.spaceBtwItems),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(review.username ?? 'Anonymous',
                      style: Theme.of(context).textTheme.titleSmall),
                  Text(
                    review.createdAt != null
                        ? EasyRFormatter.formatDate(review.createdAt)
                        : '',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            Row(
              children: List.generate(5, (i) => Icon(
                Iconsax.star,
                color: i < review.rating ? EasyRColors.primary : EasyRColors.grey,
                size: 16,
              )),
            ),
          ],
        ),
        const SizedBox(height: EasyRSizes.spaceBtwItems / 2),
        if (review.comment != null && review.comment!.isNotEmpty)
          ReadMoreText(
            review.comment!,
            trimLines: 2,
            trimMode: TrimMode.Line,
            trimExpandedText: ' Show less',
            trimCollapsedText: ' Read more',
            moreStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: EasyRColors.primary),
            lessStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: EasyRColors.primary),
          ),

        if (review.replyText != null && review.replyText!.isNotEmpty) ...[
          const SizedBox(height: EasyRSizes.spaceBtwItems / 2),
          Container(
            padding: const EdgeInsets.all(EasyRSizes.sm),
            decoration: BoxDecoration(
              color: EasyRColors.primary.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(EasyRSizes.borderRadiusMd),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(review.replyBy ?? businessName,
                        style: Theme.of(context).textTheme.labelMedium
                            ?.copyWith(color: EasyRColors.primary, fontWeight: FontWeight.bold)),
                    Text(
                      review.replyAt != null ? EasyRFormatter.formatDate(review.replyAt) : '',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(review.replyText!, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
        ],

        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            icon: Icon(
              review.replyText != null ? Iconsax.edit : Iconsax.message,
              size: 16,
            ),
            label: Text(review.replyText != null ? 'Edit reply' : 'Reply'),
            onPressed: () => controller.showReplyForm(
              context,
              review: review,
              businessName: businessName,
            ),
          ),
        ),
      ],
    );
  }
}
