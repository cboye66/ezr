import 'package:easyriz/common/widgets/image_texts/vertical_image_text.dart';
import 'package:easyriz/features/frontshop/screens/sub_category/sub_categories.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeCategories extends StatelessWidget {
  const HomeCategories({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 125,
      child: ListView.builder(
        shrinkWrap: true,
        itemBuilder: (context, index) {
          return EasyRVerticalImageText(
            textColor: Colors.white,
            backgroundColor: Colors.white,
            image: EasyRImages.productImage1, 
            title: 'Sports', 
            onTap: () => Get.to(() => const SubCategoriesScreen())
          );
        },
        itemCount: 8,
        scrollDirection: Axis.horizontal,
      ),
    );
  }
}