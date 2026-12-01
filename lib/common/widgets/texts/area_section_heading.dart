import 'package:easyriz/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class EasyRAreaSectionHeading extends StatelessWidget {
  const EasyRAreaSectionHeading({
    super.key, this.textColor, this.showActionButton = true, required this.title, this.buttonTitle, this.onPressed,
  });
  final Color? textColor;
  final bool showActionButton;
  final String title;
  final String? buttonTitle;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: Theme.of(context).textTheme.headlineMedium!.apply(color: textColor), maxLines: 1, overflow: TextOverflow.ellipsis),
        if(showActionButton) TextButton(onPressed: onPressed, child: Text(buttonTitle ?? AppLocalizations.of(context)!.nFrontshop('viewAll')))
      ],
    );
  }
}