import 'package:easyriz/common/widgets/shimmers/shimmer.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class EasyRListTileShimmer extends StatelessWidget {
  const EasyRListTileShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [ 
        Row(
          children: [ 
            EasyRShimmerEffect(width: 50, height: 50, radius: 50,),
            SizedBox(width: EasyRSizes.spaceBtwItems,),
            Column(
              children: [
                EasyRShimmerEffect(width: 100, height: 15),
                SizedBox(height: EasyRSizes.spaceBtwItems / 2),
                EasyRShimmerEffect(width: 80, height: 12),
              ],
            )
          ],
        )
      ],
    );
  }
}