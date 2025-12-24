import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/features/shop/models/brands/brand_model.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';

class ProductBrand extends StatelessWidget {
  const ProductBrand({super.key});

  @override
  Widget build(BuildContext context) {
    return EasyRoundedContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Brand', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(width: EasyRSizes.spaceBtwItems),

          TypeAheadField(
            builder: (context, ctr, focusNode) {
              return TextFormField (
                focusNode: focusNode,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Select Brand',
                  suffixIcon: Icon(Iconsax.box)
                ),
              );
            },
            suggestionsCallback: (pattern) {
              return [
                BrandModel(id: 'id', image: EasyRImages.defaultImage, name: 'Adidas'),
                BrandModel(id: 'id', image: EasyRImages.defaultImage, name: 'Nike'),
              ];
            },
            itemBuilder: (context, suggestion) {
              return ListTile(title: Text(suggestion.name));
            },
            onSelected: (suggestion) {}
          ),
        ],
      )
    );
  }
}