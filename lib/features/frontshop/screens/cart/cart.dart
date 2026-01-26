import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/texts/product_price_text.dart';
import 'package:easyriz/features/frontshop/screens/cart/widgets/cart_items.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/products/cart/add_remove_button.dart';
import '../../../../common/widgets/products/cart/cart_item.dart';
import '../../../../utils/constants/sizes.dart';
import '../checkout/checkout.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: EasyRAppBar(
          title: Text('Cart', style: Theme.of(context).textTheme.headlineSmall),
          showBackArrow: true,
        ),
        body: const Padding(
          padding: EdgeInsets.all(EasyRSizes.defaultSpace),
          child: EasyRCartItems(),
        ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
        child: ElevatedButton(onPressed: () => Get.to(const CheckoutScreen()), child: const Text('CheckOut \$256')),
      ),
    );
  }
}
