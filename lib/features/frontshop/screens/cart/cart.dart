import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/texts/product_price_text.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/products/cart/add_remove_button.dart';
import '../../../../common/widgets/products/cart/cart_item.dart';
import '../../../../utils/constants/sizes.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: EasyRAppBar(
          title: Text('Cart', style: Theme.of(context).textTheme.headlineSmall),
          showBackArrow: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: ListView.separated(
              shrinkWrap: true,
              separatorBuilder: (_, __) =>
                  const SizedBox(height: EasyRSizes.spaceBtwSections),
              itemCount: 14,
              itemBuilder: (_, index) => const Column(
                    children: [
                      EasyRCartItem(),
                      SizedBox(height: EasyRSizes.spaceBtwItems),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              SizedBox(width: 70),
                              EasyRProductQuantityWithRemoveButton(),
                            ],
                          ),
                          EasyRProductPriceText(price: '256')
                        ],
                      )
                    ],
                  )),
        ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
        child: ElevatedButton(onPressed: () {}, child: const Text('CheckOut \$256')),
      ),
    );
  }
}
