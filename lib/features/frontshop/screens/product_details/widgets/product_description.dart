import 'package:easyriz/common/widgets/texts/section_heading.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';

class EasyRProductDescription extends StatelessWidget {
  const EasyRProductDescription({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        /// Description
        EasyRSectionHeading(title: 'Description'),
        SizedBox(height: EasyRSizes.spaceBtwItems),
        ReadMoreText(
          'This is a Product description for Blue Nike Sleeve less vest. There are more things that can be added but i am just practicing and nothing else.',
          trimLines: 3,
          trimMode: TrimMode.Line,
          trimCollapsedText: ' Show more',
          trimExpandedText: 'Show less',
        ),
      ],
    );
  }
}
