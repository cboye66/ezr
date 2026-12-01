import 'package:easyriz/common/widgets/shimmers/shimmer.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class EasyRBoxesShimmer extends StatelessWidget {
  const EasyRBoxesShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(child: EasyRShimmerEffect(width: double.infinity, height: 100)),
            const SizedBox(width: EasyRSizes.spaceBtwItems),
            Expanded(child: EasyRShimmerEffect(width: double.infinity, height: 100)),
            const SizedBox(width: EasyRSizes.spaceBtwItems),
            Expanded(child: EasyRShimmerEffect(width: double.infinity, height: 100)),
          ],
        ),
      ],
    );
  }
}