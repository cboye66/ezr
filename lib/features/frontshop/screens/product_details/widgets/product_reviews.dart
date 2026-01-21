import 'package:easyriz/common/widgets/texts/section_heading.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class EasyRProductReviews extends StatelessWidget {
  const EasyRProductReviews({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const EasyRSectionHeading(title: 'Reviews (199)',),
        const SizedBox(height: EasyRSizes.spaceBtwItems),

        /// Reviews List
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 3,
          separatorBuilder: (_, __) =>
              const SizedBox(height: EasyRSizes.spaceBtwItems),
          itemBuilder: (_, index) => const EasyRUserReviewCard(),
        ),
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
                      color: Colors.amber,
                      size: 20,
                    )),
          ],
        ),
        const SizedBox(height: EasyRSizes.spaceBtwItems / 2),

        /// Review Text
        const Text(
          'Great product! Really satisfied with the quality and fast delivery. Highly recommend to everyone.',
          style: TextStyle(fontSize: 14),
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
              const Text(
                'Thank you for your review! We appreciate your feedback.',
                style: TextStyle(fontSize: 13),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
