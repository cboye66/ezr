import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class EasyRProductPriceText extends StatelessWidget {
  const EasyRProductPriceText({super.key, this.currencySign = 'FCFA ', required this.price, this.maxLines = 1, this.isLarge = false, this.lineThrough = false});

  final String currencySign;
  final String price;
  final int maxLines;
  final bool isLarge;
  final bool lineThrough;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: EasyRSizes.sm),
      child: Text(
        currencySign + price,
        maxLines: maxLines,
        overflow: TextOverflow.ellipsis,
        style: isLarge
            ? Theme.of(context).textTheme.headlineMedium!.apply(
                  decoration:
                      lineThrough ? TextDecoration.lineThrough : null,
                )
            : Theme.of(context).textTheme.bodyMedium!.apply(
                  decoration:
                      lineThrough ? TextDecoration.lineThrough : null,
                ),
      ),
    );
  }
}
