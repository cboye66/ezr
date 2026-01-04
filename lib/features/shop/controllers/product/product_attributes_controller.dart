import 'package:easyriz/features/shop/controllers/product/product_variations_controller.dart';
import 'package:easyriz/features/shop/models/products/product_attribute_model.dart';
import 'package:easyriz/utils/popups/dialogs.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductAttributeController extends GetxController {

  static ProductAttributeController get instance => Get.find();

  final isLoading = false.obs;
  final attributesFormKey = GlobalKey<FormState>();

  TextEditingController attributeName = TextEditingController();
  TextEditingController attributes = TextEditingController();

  final RxList<ProductAttributeModel> productAttributes = <ProductAttributeModel>[].obs;

  void addNewAttribute() {
    if(!attributesFormKey.currentState!.validate()) {
      return;
    }

    productAttributes.add(ProductAttributeModel(name: attributeName.text.trim(), values: attributes.text.trim().split('|').toList()));

    attributeName.text = '';
    attributes.text = '';
  }

  void removeAttribute(int index, BuildContext context) {
    EasyRDialogs.defaultDialog(
      context: context,
      onConfirm: () {
        Navigator.of(context).pop();
        productAttributes.removeAt(index);

        ProductVariationController.instance.productVariations.value = [];
      }    
    );
  }

  void resetProductAttributes() {
    productAttributes.clear();
  }
}