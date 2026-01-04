import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/features/shop/controllers/product/edit_product_controller.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductTitleAndDescription extends StatelessWidget {
  const ProductTitleAndDescription({super.key});

  @override
  Widget build(BuildContext context) {
    final editController = Get.put(EditProductController());
    return EasyRoundedContainer(
      child: Form(
        key: editController.titleDescriptionFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Basic Information', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: EasyRSizes.spaceBtwItems,),

            TextFormField(
              controller: editController.title,
              validator: (value) => EasyRValidator.validateEmptyText('Product Title', value),
              decoration: const InputDecoration(labelText: 'Product Title'),

            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),

            SizedBox(
              height: 300,
              child: TextFormField (
                expands: true,
                maxLines: null,
                textAlign: TextAlign.start,
                controller: editController.description,
                keyboardType: TextInputType.multiline,
                textAlignVertical: TextAlignVertical.top,
                validator: (value) => EasyRValidator.validateEmptyText('Product Description', value),
                decoration: const InputDecoration(
                  alignLabelWithHint: true,
                  labelText: 'Product Description',
                  hintText: 'Add your Product Description here ...',
                ),
              )
            )
          ],
        )
      )
    );
  }
}