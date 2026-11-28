import 'package:easyriz/data/repositories/setting/setting_repository.dart';
import 'package:easyriz/features/frontshop/screens/all_shops/shops_products.dart';
import 'package:easyriz/features/personalization/models/settings/setting_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Named-route entry point for deep links and banner taps targeting a shop.
/// Expects Get.arguments to be the shop owner's userId string.
class ShopByIdScreen extends StatelessWidget {
  const ShopByIdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final shopUserId = Get.arguments as String?;
    if (shopUserId == null || shopUserId.isEmpty) {
      return const Scaffold(body: Center(child: Text('Shop not found')));
    }
    return FutureBuilder<SettingsModel?>(
      future: SettingsRepository.instance.getSettingsByUserId(shopUserId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        final shop = snapshot.data;
        if (shop == null) {
          return const Scaffold(body: Center(child: Text('Shop not found')));
        }
        return ShopsProducts(shop: shop);
      },
    );
  }
}
