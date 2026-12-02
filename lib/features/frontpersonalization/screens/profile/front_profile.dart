import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/images/image_uploader.dart';
import 'package:easyriz/common/widgets/layouts/wide_screen_wrapper.dart';
import 'package:easyriz/common/widgets/texts/area_section_heading.dart';
import 'package:easyriz/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:easyriz/features/frontpersonalization/screens/profile/widgets/profile_menu.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

class FrontProfileScreen extends StatelessWidget {
  const FrontProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ProfilesController.instance;
    // Reload if email hasn't been set yet — deferred to avoid setState during build
    if (controller.profileEmail.value.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) => controller.fetchProfileDetails());
    }
    return Obx(() {
      // observing preferredLanguage forces a rebuild when locale changes
      final _ = controller.preferredLanguage.value;
      final l = AppLocalizations.of(context)!;
      return Scaffold(
        appBar: EasyRAppBar(showBackArrow: true, title: Text(l.nFrontProfile('title'))),
        body: EasyRWideScreenWrapper(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: Column(
                      children: [
                        Obx(() => EasyRImageUploader(
                          imageType: controller.profiles.value.profileImage != null
                              ? ImageType.network
                              : ImageType.asset,
                          image: controller.profiles.value.profileImage ?? EasyRImages.blueAppLogo,
                          width: 80,
                          height: 80,
                          circular: true,
                          loading: controller.loading.value,
                          onIconButtonPressed: () => controller.updateProfileImage(),
                        )),
                      ],
                    ),
                  ),

                  const SizedBox(height: EasyRSizes.spaceBtwItems),
                  const Divider(),
                  const SizedBox(height: EasyRSizes.spaceBtwItems),
                EasyRAreaSectionHeading(title: l.nFrontProfile('accountDetails'), showActionButton: false),
                const SizedBox(height: EasyRSizes.spaceBtwItems),

                EasyRProfileMenu(
                  title: l.nFrontProfile('username'),
                  value: controller.profiles.value.username ?? '',
                  onPressed: () => _showUsernameEditor(context, controller, l),
                ),
                EasyRProfileMenu(
                  title: l.nFrontProfile('email'),
                  value: controller.profileEmail.value,
                  onPressed: () {},
                  icon: Icons.lock_outline,
                ),

                const SizedBox(height: EasyRSizes.spaceBtwItems * 12),
                const Divider(),

                Center(
                  child: SizedBox(
                    width: double.infinity / 4,
                    child: ElevatedButton(
                      onPressed: () => _deleteAccountDialog(context, l),
                      style: Theme.of(context).elevatedButtonTheme.style?.copyWith(
                            backgroundColor: WidgetStateProperty.all(EasyRColors.error),
                          ),
                      child: Text(l.nFrontProfile('deleteAccount')),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    });
  }

  void _showUsernameEditor(BuildContext context, ProfilesController controller, AppLocalizations l) {
    Get.bottomSheet(
      Material(
        color: EasyRHelperFunctions.isDarkMode(context) ? EasyRColors.darkGrey : EasyRColors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(EasyRSizes.cardRadiusLg)),
        child: Padding(
          padding: EdgeInsets.only(
            left: EasyRSizes.defaultSpace,
            right: EasyRSizes.defaultSpace,
            top: EasyRSizes.defaultSpace,
            bottom: MediaQuery.of(context).viewInsets.bottom + EasyRSizes.defaultSpace,
          ),
          child: Form(
            key: controller.formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.nFrontProfile('editUsername'), style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: EasyRSizes.spaceBtwItems),
                TextFormField(
                  controller: controller.usernameController,
                  decoration: InputDecoration(labelText: l.nFrontProfile('username')),
                  validator: (v) => (v == null || v.trim().isEmpty) ? l.nFrontProfile('usernameEmpty') : null,
                ),
                const SizedBox(height: EasyRSizes.spaceBtwItems),
                SizedBox(
                  width: double.infinity,
                  child: Obx(() => ElevatedButton(
                    onPressed: controller.loading.value
                        ? null
                        : () {
                            controller.updateProfileInformation();
                            Get.back();
                          },
                    child: controller.loading.value
                        ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                        : Text(l.nFrontProfile('save')),
                  )),
                ),
              ],
            ),
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }

  void _deleteAccountDialog(BuildContext context, AppLocalizations l) {
    Get.defaultDialog(
      title: l.nFrontProfile('deleteAccount'),
      titleStyle: Theme.of(Get.context!).textTheme.headlineMedium!.apply(color: EasyRColors.error),
      middleText: 'Are you sure you want to delete this account? This action cannot be undone.',
      middleTextStyle: Theme.of(Get.context!).textTheme.bodyLarge!.apply(color: EasyRColors.darkerGrey, fontSizeDelta: 1.6),
      backgroundColor: EasyRColors.white,
      buttonColor: EasyRColors.error,
      radius: EasyRSizes.xs,
      textCancel: 'Cancel',
      textConfirm: 'Delete',
      onConfirm: () {
        context.read<AuthBloc>().add(AuthDeleteAccount());
        Get.offAllNamed(BaseRoutes.login);
      },
      onCancel: () => {},
    );
  }
}
