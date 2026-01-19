import 'package:flutter/material.dart';
import 'package:easyriz/common/widgets/products/product_card_vertical.dart';
import 'package:easyriz/utils/constants/sizes.dart';

class EasyRGridLayout extends StatelessWidget {
  const EasyRGridLayout({
    super.key,
    required this.itemCount,
    this.mainAxisExtent = 340,
    required this.itemBuilder,
  });

  final int itemCount;
  final double? mainAxisExtent;
  final Widget? Function(BuildContext, int) itemBuilder;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: itemCount,
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: EasyRSizes.gridViewSpacing,
        crossAxisSpacing: EasyRSizes.gridViewSpacing,
        mainAxisExtent: mainAxisExtent,
      ),
      itemBuilder: itemBuilder,
    );
  }
}
