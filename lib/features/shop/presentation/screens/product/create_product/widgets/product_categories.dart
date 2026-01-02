import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class ProductCategories extends StatelessWidget {
  const ProductCategories({super.key});

  @override
  Widget build(BuildContext context) {
    return EasyRoundedContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Categories', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: EasyRSizes.spaceBtwItems),
          MultiSelectDialogField(
            buttonText: const Text("Select Categories"),
            title: const Text("Categories"),
            items: [
              MultiSelectItem(CategoryModel(id: 'id', name: 'Shoes', image: 'image', isFeatured: true), 'Shoes'),
              MultiSelectItem(CategoryModel(id: 'id', name: 'Shirts', image: 'image', isFeatured: false), 'Shirts')
            ], 
            onConfirm: (values) {},
            listType: MultiSelectListType.CHIP,
          ),
        ],
      ),
    );
  }
}