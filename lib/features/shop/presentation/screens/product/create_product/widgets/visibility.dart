// ignore_for_file: deprecated_member_use
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/features/shop/controllers/product/create_product_controller.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductVisibilityWidget extends StatelessWidget {
  const ProductVisibilityWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CreateProductController>();
    return EasyRoundedContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Visibility', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: EasyRSizes.spaceBtwItems),
          Obx(() => Column(
            children: [
              RadioListTile<ProductVisibility>(
                value: ProductVisibility.published,
                groupValue: controller.productVisibility.value,
                onChanged: (v) => controller.productVisibility.value = v!,
                title: const Text('Published'),
                subtitle: const Text('Visible to customers'),
                tileColor: Colors.transparent,
                dense: true,
              ),
              RadioListTile<ProductVisibility>(
                value: ProductVisibility.hidden,
                groupValue: controller.productVisibility.value,
                onChanged: (v) => controller.productVisibility.value = v!,
                title: const Text('Hidden'),
                subtitle: const Text('Not visible to customers'),
                tileColor: Colors.transparent,
                dense: true,
              ),
            ],
          )),
        ],
      ),
    );
  }
}
