import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/common/widgets/products/card/product_card_horizontal.dart';
import 'package:easyriz/common/widgets/texts/area_section_heading.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class SubCategoriesScreen extends StatelessWidget {
  const SubCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: EasyRAppBar(
        title: Text('Shoes', style: Theme.of(context).textTheme.headlineLarge),
        showBackArrow: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            children: [
              const EasyRoundedImage(
                  width: double.infinity,
                  height: 250,
                  applyImageRadius: true,
                  imageType: ImageType.asset,
                  image: EasyRImages.promoBanner2),
              //const EasyRoundedImage(image: EasyRImages.promoBanner1, height: 270, imageType: ImageType.asset, width: double.infinity,),
              const SizedBox(
                height: EasyRSizes.spaceBtwSections,
              ),

              Column(
                children: [
                  EasyRAreaSectionHeading(
                    title: 'Sports Shoes',
                    onPressed: () {},
                  ),
                  const SizedBox(
                    height: EasyRSizes.spaceBtwItems / 2,
                  ),
                  SizedBox(
                    height: 120,
                    child: ListView.separated(
                        itemCount: 4,
                        scrollDirection: Axis.horizontal,
                        separatorBuilder: (context, index) =>
                            const SizedBox(width: EasyRSizes.spaceBtwItems),
                        itemBuilder: (context, index) =>
                            const EasyRProductCardHorizontal()),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
