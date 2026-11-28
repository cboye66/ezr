import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/features/shop/controllers/banner/edit_banner_controller.dart';
import 'package:easyriz/routes/app_screens.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../../l10n/app_localizations.dart';
import '../../../../../../../utils/constants/image_strings.dart';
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
        key: controller.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Add your form fields here
            const SizedBox(
              height: EasyRSizes.sm,
            ),
            Text(AppLocalizations.of(context)!.nBanners('update')),
            const SizedBox(
              height: EasyRSizes.spaceBtwSections,
            ),

            // Banner Image Field
            Column(
              children: [
                Obx(
                  () => EasyRoundedImage(
                    width: 400,
                    height: 200,
                    backgroundColor: EasyRColors.primary,
                    image: controller.imageURL.value.isNotEmpty
                        ? controller.imageURL.value
                        : EasyRImages.defaultImage,
                    imageType: controller.imageURL.value.isEmpty
                        ? ImageType.asset
                        : ImageType.network,
                  ),
                ),
                const SizedBox(height: EasyRSizes.spaceBtwItems),
                TextButton(
                    onPressed: () => controller.pickImage(),
                    child: Text(AppLocalizations.of(context)!.nBanners('image'))),
                const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                Text('Make your Banner active or inactive',
                    style: Theme.of(context).textTheme.bodyMedium),
                Obx(
                  () => CheckboxMenuButton(
                      value: controller.isActive.value,
                      onChanged: (value) {
                        controller.isActive.value = value ?? false;
                      },
                      child: Text(AppLocalizations.of(context)!.nBanners('active'))),
                ),
                const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                Obx(() {
                  return DropdownButton<String>(
                    value: controller.targetScreen.value,
                    onChanged: (String? newValue) =>
                        controller.targetScreen.value = newValue!,
                    items: AppScreens.allAppScreensItems
                        .map<DropdownMenuItem<String>>((value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                  );
                }),
                const SizedBox(height: EasyRSizes.spaceBtwInputFields),

                // Target type selector
                Text('Banner target type', style: Theme.of(context).textTheme.bodyMedium),
                Obx(() => DropdownButton<String>(
                  value: controller.targetType.value,
                  onChanged: (v) => controller.targetType.value = v!,
                  items: const [
                    DropdownMenuItem(value: 'route', child: Text('App screen')),
                    DropdownMenuItem(value: 'shop', child: Text('Shop')),
                    DropdownMenuItem(value: 'product', child: Text('Product')),
                  ],
                )),
                Obx(() => controller.targetType.value != 'route'
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: EasyRSizes.spaceBtwItems),
                          Text(
                            controller.targetType.value == 'shop'
                                ? 'Shop owner user ID'
                                : 'Product ID',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: EasyRSizes.spaceBtwItems / 2),
                          TextFormField(
                            controller: controller.targetIdController,
                            decoration: InputDecoration(
                              hintText: controller.targetType.value == 'shop'
                                  ? 'e.g. a1b2c3d4-...'
                                  : 'e.g. 42',
                            ),
                          ),
                        ],
                      )
                    : const SizedBox.shrink()),
                const SizedBox(height: EasyRSizes.spaceBtwInputFields * 2),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      controller.updateBanner(banner);
                      Get.back();
                    },
                    child: Text(AppLocalizations.of(context)!.nBanners('update')),
                  ),
                ),
                const SizedBox(height: EasyRSizes.spaceBtwInputFields * 2),
              ],
            )
          ],
        ),
      ),
    );
  }
}
