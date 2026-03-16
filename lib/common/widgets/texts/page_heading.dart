import 'package:flutter/material.dart';


class EasyRPageHeading extends StatelessWidget {
  const EasyRPageHeading({
    super.key,required this.heading,  this.rightSideWidget,
  });

  final String heading;
  final Widget? rightSideWidget;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(heading, style: Theme.of(context).textTheme.headlineMedium),
        rightSideWidget ?? const SizedBox(),
      ],
    );
  }
}