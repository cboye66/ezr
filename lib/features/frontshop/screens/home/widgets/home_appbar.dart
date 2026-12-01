import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/products/cart/cart_menu_icon.dart';
import 'package:easyriz/features/frontpersonalization/controllers/notification_controller.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EasyRHomeAppBar extends StatelessWidget {
  const EasyRHomeAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return EasyRAppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppLocalizations.of(context)!.homeAppbarTitle, style: Theme.of(context).textTheme.labelMedium!.apply(color: EasyRColors.grey)),
          Text(AppLocalizations.of(context)!.homeAppbarSubTitle, style: Theme.of(context).textTheme.headlineSmall!.apply(color: EasyRColors.white))
        ],
      ),
      actions: [
        Obx(() {
          final count = NotificationController.instance.unreadCount.value;
          return Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined, color: EasyRColors.white),
                onPressed: () => Get.toNamed(BaseRoutes.notifications),
              ),
              if (count > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                    child: Text(
                      count > 99 ? '99+' : '$count',
                      style: const TextStyle(color: Colors.white, fontSize: 9),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          );
        }),
        const EasyRCartCounterIcon(iconColor: EasyRColors.white, counterBgColor: EasyRColors.white, counterTextColor: EasyRColors.black),
      ],
    );
  }
}
