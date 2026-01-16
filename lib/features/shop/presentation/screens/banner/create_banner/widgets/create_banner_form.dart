import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/features/shop/controllers/banner/create_banner_controller.dart';
import 'package:easyriz/routes/app_screens.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:easyriz/utils/constants/image_strings.dart';

import '../../../../../../../l10n/app_localizations.dart';

class CreateBannerForm extends StatelessWidget {
  const CreateBannerForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CreateBannerController());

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
              Text(AppLocalizations.of(context)!.nBanners('create')),
              const SizedBox(
                height: EasyRSizes.spaceBtwSections,
              ),

              // Banner Image Field
              Column(
                children: [
                  Obx(
                    () => GestureDetector(
                      onTap: () => controller.pickImage(),
                      child: EasyRoundedImage(
                        width: 400,
                        height: 200,
                        backgroundColor: EasyRColors.primaryBackground,
                        image: controller.imageURL.value.isNotEmpty
                            ? controller.imageURL.value
                            : EasyRImages.defaultImage,
                        imageType: controller.imageURL.value.isEmpty
                            ? ImageType.asset
                            : ImageType.network,
                      ),
                    ),
                  ),
                  const SizedBox(height: EasyRSizes.spaceBtwItems),
                  TextButton(
                      onPressed: () => controller.pickImage(),
                      child: Text(AppLocalizations.of(context)!.nBanners('image'))),
                ],
              ),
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
                  onChanged: (String? newValue) => controller.targetScreen.value = newValue!,
                  items: AppScreens.allAppScreensItems
                      .map<DropdownMenuItem<String>>((value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                );
              }),
              const SizedBox(height: EasyRSizes.spaceBtwInputFields * 2),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () { controller.createBanner(); Get.back(); },
                  child: Text(AppLocalizations.of(context)!.nBanners('create')),
                ),
              ),
              const SizedBox(height: EasyRSizes.spaceBtwInputFields * 2)
            ],
          )),
    );
  }
}
