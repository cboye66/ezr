import 'package:easyriz/common/widgets/images/t_circular_image.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class EasyRUserProfileTile extends StatelessWidget {
  const EasyRUserProfileTile({
    super.key, required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const EasyRCircularImage(
        image: EasyRImages.user,
        width: 70,
        height: 70,
        padding: 0,
      ),
      title: Text('username me', style: Theme.of(context).textTheme.bodyMedium!.apply(color: EasyRColors.white)),
      subtitle: Text('support@easyriz.com', style: Theme.of(context).textTheme.bodyMedium!.apply(color: EasyRColors.white)),
      trailing: IconButton(onPressed: onPressed, icon: const Icon(Iconsax.edit, color: EasyRColors.white)),
    );
  }
}