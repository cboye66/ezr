import 'package:easyriz/common/widgets/texts/section_heading.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';

class EasyRProductDescription extends StatelessWidget {
  const EasyRProductDescription({super.key, required this.description});

  final String description;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// Description
        const EasyRSectionHeading(title: 'Description'),
        const SizedBox(height: EasyRSizes.spaceBtwItems),
        ReadMoreText(
          //'This is a Product description for Blue Nike Sleeve less vest. There are more things that can be added but i am just practicing and nothing else.',
          description,
          trimLines: 2,
          trimMode: TrimMode.Line,
          trimCollapsedText: ' Show more',
          trimExpandedText: 'Show less',
          moreStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
          lessStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
        ),
      ],
    );
  }
}
