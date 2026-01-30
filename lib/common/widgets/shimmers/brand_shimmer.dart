import 'package:easyriz/common/widgets/layouts/grid_layout.dart';
import 'package:easyriz/common/widgets/shimmers/shimmer.dart';
import 'package:flutter/material.dart';

class EasyRBrandsShimmer extends StatelessWidget {
  const EasyRBrandsShimmer({super.key, this.itemCount = 4});

  final int itemCount;
  @override
  Widget build(BuildContext context) {
    return EasyRGridLayout(
      mainAxisExtent: 80,
      itemCount: itemCount,
      itemBuilder: (_, index) => const EasyRShimmerEffect(width: 300, height: 80)
    );
  }
}