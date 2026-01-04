import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:easyriz/common/widgets/layouts/sidebars/sidebar_one_controller.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';

class MenuItemOne extends StatelessWidget {
  const MenuItemOne({super.key,
    required this.route,
    required this.icon,
    required this.itemName,
  });

  final String route;
  final IconData icon;
  final String itemName;

  @override
  Widget build(BuildContext context) {

    final menuController = Get.put(SidebarOneController());


    return InkWell(
      onTap: () => menuController.menuOnTap(route),
      onHover: (hovering) => hovering ? menuController.changeHoverItem(route) : menuController.changeHoverItem(''),
      child: Obx (
        () => Padding(
          padding: const EdgeInsets.symmetric(vertical: EasyRSizes.xs),
          child: Container(
            decoration: BoxDecoration(
              color: menuController.isHover(route) ? EasyRColors.hoverPrimary : menuController.isActive(route) ? EasyRColors.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(EasyRSizes.cardRadiusMd)
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: EasyRSizes.lg, right: EasyRSizes.md, top: EasyRSizes.md, bottom: EasyRSizes.md),
                  child: menuController.isActive(route) ? Icon(icon, color: EasyRColors.white) : Icon(icon, color: menuController.isHover(route) ?
                        EasyRColors.white : EasyRColors.grey),
                ),

                if (menuController.isHover(route) || menuController.isActive(route))
                  Flexible(child: Text(itemName, style: Theme.of(context).textTheme.bodyMedium!.apply(color: EasyRColors.white).apply(fontSizeDelta: 1.5)))
                else
                  Flexible(child: Text(itemName, style: Theme.of(context).textTheme.bodyMedium!.apply(color: EasyRColors.darkGrey).apply(fontSizeDelta: 1.5)))
                
              ],
            ),
          ),
        ),
      ),
    );
  }
}