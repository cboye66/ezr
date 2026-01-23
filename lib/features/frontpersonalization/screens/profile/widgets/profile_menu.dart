import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class EasyRProfileMenu extends StatelessWidget {
  const EasyRProfileMenu({
    super.key, required this.onPressed, required this.title, required this.value, this.icon = Iconsax.arrow_right_34
  });

  final IconData icon;
  final VoidCallback onPressed;
  final String title, value;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: EasyRSizes.spaceBtwItems / 2),
        child: Row(
          children: [
            Expanded(flex: 3, child: Text(title, style: Theme.of(context).textTheme.bodySmall, overflow: TextOverflow.ellipsis,)),
            Expanded(flex: 5, child: Text(value, style: Theme.of(context).textTheme.bodyLarge, overflow: TextOverflow.ellipsis,)),
            Expanded(child: Icon(icon, size: 20),)
          ],
        ),
      ),
    );
  }
}