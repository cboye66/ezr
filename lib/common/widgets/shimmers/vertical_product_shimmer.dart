import 'package:easyriz/common/widgets/layouts/grid_layout.dart';
import 'package:easyriz/common/widgets/shimmers/shimmer.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class EasyRVerticalProductShimmer extends StatelessWidget {
  const EasyRVerticalProductShimmer({super.key, this.itemCount = 4});

  final int itemCount;
  
  @override
  Widget build(BuildContext context) {
    return EasyRGridLayout(
      itemCount: itemCount, 
      itemBuilder: (_, __) => const SizedBox(
        width: 180,
        child: Column (
          children: [
            EasyRShimmerEffect(width: 180, height: 180),
            SizedBox(height: EasyRSizes.spaceBtwItems,),

            //Text
            EasyRShimmerEffect(width: 160, height: 15),
            SizedBox(height: EasyRSizes.spaceBtwItems / 2,),
            EasyRShimmerEffect(width: 110, height: 15),                      
          ],
        )
      ),
    );
  }
}