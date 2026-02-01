import 'package:easyriz/common/widgets/icons/t_circular_icon.dart';
import 'package:easyriz/features/frontshop/controllers/favourite_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class EasyRFavouriteIcon extends StatelessWidget {
  const EasyRFavouriteIcon({
    super.key, required this.productId,
  });

  final String productId;


  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FavouritesController());
    return Obx(
      () => EasyRCircularIcon(
        icon: controller.isFavourite(productId) ? Iconsax.heart5 :  Iconsax.heart,
        color: controller.isFavourite(productId) ?  Colors.red : null,
        onPressed: () => controller.toggleFavouriteStatus(productId),
      ),
    );
  }
}