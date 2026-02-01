import 'package:easyriz/common/widgets/texts/section_heading.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';

class EasyRProductReviews extends StatelessWidget {
  const EasyRProductReviews({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EasyRSectionHeading(
          title: 'Reviews (199)',
        ),
        SizedBox(height: EasyRSizes.spaceBtwItems),
        EasyRUserReviewCard(),
        EasyRUserReviewCard()
      ],
    );
  }
}

class EasyRUserReviewCard extends StatelessWidget {
  const EasyRUserReviewCard({super.key});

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
                const CircleAvatar(
                  radius: 20,
                  child: Icon(Icons.person),
                ),
                const SizedBox(width: EasyRSizes.spaceBtwItems),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('John Doe',
                        style: Theme.of(context).textTheme.titleMedium),
                    Text('2 days ago',
                        style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ],
            ),
            IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
          ],
        ),
        const SizedBox(height: EasyRSizes.spaceBtwItems / 2),

        /// Rating
        Row(
          children: [
            ...List.generate(
                5,
                (index) => Icon(
                      index < 4 ? Icons.star : Icons.star_border,
                      color: EasyRColors.primary,
                      size: 20,
                    )),
          ],
        ),
        const SizedBox(height: EasyRSizes.spaceBtwItems / 2),

        /// Review Text
        ReadMoreText(
          'Great product! this is the best thing so far Really satisfied with the quality and fast delivery. Highly recommend to everyone.',
          trimLines: 2,
          trimMode: TrimMode.Line,
          trimExpandedText:
              AppLocalizations.of(context)!.nFrontshop('showLess'),
          trimCollapsedText:
              AppLocalizations.of(context)!.nFrontshop('readMore'),
          moreStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: EasyRColors.primary),
          lessStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: EasyRColors.primary),
        ),
        const SizedBox(height: EasyRSizes.spaceBtwItems),

        /// Company Reply
        Container(
          padding: const EdgeInsets.all(EasyRSizes.md),
          decoration: BoxDecoration(
            color: Colors.grey.withOpacity(0.1),
            borderRadius: BorderRadius.circular(EasyRSizes.borderRadiusMd),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('EasyRiz Store',
                      style: Theme.of(context).textTheme.titleSmall),
                  Text('1 day ago',
                      style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
              const SizedBox(height: EasyRSizes.spaceBtwItems / 2),
              ReadMoreText(
                'Thank you for your review! We appreciate your feedback. You are the best user and best user deserve good things from us.',
                trimLines: 2,
                trimMode: TrimMode.Line,
                trimExpandedText:
                    AppLocalizations.of(context)!.nFrontshop('showLess'),
                trimCollapsedText:
                    AppLocalizations.of(context)!.nFrontshop('readMore'),
                moreStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: EasyRColors.primary),
                lessStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: EasyRColors.primary),
              ),
            ],
          ),
        ),
        const SizedBox(height: EasyRSizes.spaceBtwSections),
      ],
    );
  }
}
