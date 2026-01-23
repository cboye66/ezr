import 'package:easyriz/common/widgets/image_texts/vertical_image_text.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:flutter/material.dart';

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
          return EasyRVerticalImageText(image: EasyRImages.defaultImage, title: 'C Image', onTap: () {});
        },
        itemCount: 8,
        scrollDirection: Axis.horizontal,
      ),
    );
  }
}