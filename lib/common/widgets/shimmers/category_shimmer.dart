import 'package:easyriz/common/widgets/shimmers/shimmer.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';


class EasyRCateogryShimmer extends StatelessWidget {
  const EasyRCateogryShimmer({
    super.key,
    this.itemCount = 6,
  });

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: ListView.separated(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        separatorBuilder: (_, __) => const SizedBox(width: EasyRSizes.spaceBtwItems), 
        itemCount: itemCount,
        itemBuilder: (_,__) {
          return const Column(
            children: [
              EasyRShimmerEffect(width: 55, height: 55, radius: 55,),
              SizedBox(height: EasyRSizes.spaceBtwItems / 2),
              EasyRShimmerEffect(width: 55, height: 8),
            ],
          );
        }
      ),
    );
  }
}
