import 'package:flutter/material.dart';

class EasyRProductText extends StatelessWidget {
  const EasyRProductText({super.key, this.currencySing = '\$', required this.price, this.maxLines = 1, this.isLarge = false, this.lineThrough = false});

  final String currencySing;
  final String price;
  final int maxLines;
  final bool isLarge;
  final bool lineThrough;

  @override
  Widget build(BuildContext context) {
    return Text(
      currencySing + price,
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
    );
  }
}
