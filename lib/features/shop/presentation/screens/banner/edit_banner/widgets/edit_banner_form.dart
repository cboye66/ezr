import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../../utils/constants/image_strings.dart';
import '../../../../../controllers/banner/edit_banner_controller.dart'
    show EditBannerController;
import '../../../../../models/banners/banner_model.dart';

class EditBannerForm extends StatelessWidget {
  const EditBannerForm({super.key, required this.banner});

  final BannerModel banner;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EditBannerController());

    controller.init(banner);
    return EasyRoundedContainer(
      width: 500,
      padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
      child: Form(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Add your form fields here
            const SizedBox(
              height: EasyRSizes.sm,
            ),
            const Text('Edit Banner'),
            const SizedBox(
              height: EasyRSizes.spaceBtwSections,
            ),

            // Banner Image Field
            Column(
              children: [
                GestureDetector(
                  child: const EasyRoundedImage(
                    width: 400,
                    height: 200,
                    backgroundColor: EasyRColors.primary,
                    image: EasyRImages.defaultImage,
                    imageType: ImageType.asset,
                  ),
                ),
                const SizedBox(height: EasyRSizes.spaceBtwItems),
                TextButton(onPressed: () {}, child: const Text('Select Image')),
                const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                Text('Make your Banner active or inactive',
                    style: Theme.of(context).textTheme.bodyMedium),
                CheckboxMenuButton(
                    value: true,
                    onChanged: (value) {},
                    child: const Text('Active')),
                const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                DropdownButton<String>(
                    value: 'search',
                    onChanged: (value) {},
                    items: const [
                      DropdownMenuItem(value: 'search', child: Text('Search')),
                      DropdownMenuItem(value: 'home', child: Text('Home')),
                    ]),
                const SizedBox(height: EasyRSizes.spaceBtwInputFields * 2),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {controller.updateBanner(banner); Get.back();},
                    child: const Text('Update Banner'),
                  ),
                ),
                const SizedBox(height: EasyRSizes.spaceBtwInputFields)
              ],
            )
          ],
        ),
      ),
    );
  }
}
