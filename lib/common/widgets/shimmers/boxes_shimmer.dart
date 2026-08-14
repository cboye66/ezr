import 'package:easyriz/common/widgets/shimmers/shimmer.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class EasyRBoxesShimmer extends StatelessWidget {
  const EasyRBoxesShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            EasyRShimmerEffect(width: 107, height: 100),
            SizedBox(width: EasyRSizes.spaceBtwItems),
            EasyRShimmerEffect(width: 107, height: 100),
            SizedBox(width: EasyRSizes.spaceBtwItems),
            EasyRShimmerEffect(width: 107, height: 100),
            
          ],
        ),
      ],
    );
  }
}