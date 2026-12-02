import 'package:easyriz/common/core/cubits/app_user/app_user_cubit.dart';
import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/containers/primary_header_container.dart';
import 'package:easyriz/common/widgets/layouts/wide_screen_wrapper.dart';
import 'package:easyriz/common/widgets/list_tiles/settings_menu_tile.dart';
import 'package:easyriz/common/widgets/list_tiles/user_profile_tile.dart';
import 'package:easyriz/common/widgets/texts/area_section_heading.dart';
import 'package:easyriz/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:easyriz/features/frontpersonalization/screens/profile/front_profile.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/currencies.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:easyriz/utils/helpers/biometric_service.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:package_info_plus/package_info_plus.dart';

class FrontSettingsScreen extends StatelessWidget {
  const FrontSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsController = SettingsController.instance;
    if (settingsController.settings.value.userId.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) => settingsController.fetchSettingDetails());
    }
    return Obx(() {
      final _ = ProfilesController.instance.preferredLanguage.value;
      final l = AppLocalizations.of(context)!;
      return Scaffold(
        body: EasyRWideScreenWrapper(
          maxWidth: 900,
          child: SingleChildScrollView(
          child: Column(
            children: [
              EasyRPrimaryHeaderContainer(
                child: Column(
                  children: [
                    EasyRAppBar(title: Text(l.nFrontSettings('account'), style: Theme.of(context).textTheme.headlineMedium!.apply(color: EasyRColors.white))),
                    const SizedBox(height: EasyRSizes.spaceBtwItems),
                    EasyRUserProfileTile(onPressed: () => Get.to(() => const FrontProfileScreen())),
                    const SizedBox(height: EasyRSizes.spaceBtwSections),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    EasyRAreaSectionHeading(title: l.nFrontSettings('myEasyriz'), showActionButton: false),
                    const SizedBox(height: EasyRSizes.spaceBtwItems),

                    EasyRSettingsMenuTile(
                      icon: Iconsax.safe_home,
                      title: l.nFrontSettings('myAddresses'),
                      subTitle: l.nFrontSettings('myAddressesSub'),
                      onTap: () => Get.toNamed(BaseRoutes.addresses),
                    ),
                    EasyRSettingsMenuTile(
                      icon: Iconsax.shopping_cart,
                      title: l.nFrontSettings('myCart'),
                      subTitle: l.nFrontSettings('myCartSub'),
                      onTap: () => Get.toNamed(BaseRoutes.cartItems),
                    ),
                    EasyRSettingsMenuTile(
                      icon: Iconsax.bag_tick,
                      title: l.nFrontSettings('myOrders'),
                      subTitle: l.nFrontSettings('myOrdersSub'),
                      onTap: () => Get.toNamed(BaseRoutes.userOrders),
                    ),

                    const SizedBox(height: EasyRSizes.spaceBtwSections),
                    EasyRAreaSectionHeading(title: l.nFrontSettings('preferences'), showActionButton: false),
                    const SizedBox(height: EasyRSizes.spaceBtwItems),
                    Obx(() {
                      final profilesController = ProfilesController.instance;
                      return Column(
                        children: [
                          EasyRSettingsMenuTile(
                            icon: Iconsax.dollar_circle,
                            title: l.nFrontProfile('currency'),
                            subTitle: profilesController.preferredCurrency.value,
                            onTap: () => _showCurrencyPicker(context, profilesController, l),
                          ),
                          EasyRSettingsMenuTile(
                            icon: Iconsax.language_circle,
                            title: l.nFrontProfile('language'),
                            subTitle: l.nFrontProfile(profilesController.preferredLanguage.value),
                            onTap: () => _showLanguagePicker(context, profilesController, l),
                          ),
                        ],
                      );
                    }),

                    const SizedBox(height: EasyRSizes.spaceBtwSections),
                    BlocBuilder<AppUserCubit, AppUserState>(
                      builder: (context, state) =>
                          state is AppUserLoggedIn ? const _BiometricToggle() : const SizedBox.shrink(),
                    ),

                    const SizedBox(height: EasyRSizes.spaceBtwSections),
                    Obx(() {
                      final role = UserRole.fromString(settingsController.settings.value.userRole);
                      return role.canAccessDashboard
                          ? SizedBox(
                              width: kIsWeb ? EasyRSizes.buttonWidth * 2 : double.infinity,
                              child: ElevatedButton(
                                onPressed: () => Get.offAndToNamed(BaseRoutes.dashboard),
                                style: Theme.of(context).iconButtonTheme.style,
                                child: Text(l.nFrontSettings('goToShop')),
                              ),
                            )
                          : const SizedBox.shrink();
                    }),

                    const SizedBox(height: EasyRSizes.spaceBtwSections),
                    Obx(() {
                      final isLoggedIn = settingsController.settings.value.userId.isNotEmpty;
                      return Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Expanded(
                            child: SizedBox(
                              width: kIsWeb ? EasyRSizes.buttonWidth * 2 : EasyRDeviceUtils.getScreenWidth(context) / 2,
                              child: isLoggedIn
                                  ? const LogoutWidget()
                                  : ElevatedButton(
                                      onPressed: () => Get.toNamed(BaseRoutes.login),
                                      style: Theme.of(context).iconButtonTheme.style,
                                      child: Text(l.nFrontSettings('signIn')),
                                    ),
                            ),
                          ),
                          const SizedBox(width: EasyRSizes.spaceBtwItems),
                          Expanded(
                            child: SizedBox(
                              width: kIsWeb ? EasyRSizes.buttonWidth * 2 : EasyRDeviceUtils.getScreenWidth(context) / 2,
                              child: isLoggedIn
                                  ? const SizedBox.shrink()
                                  : ElevatedButton(
                                      onPressed: () => Get.toNamed(BaseRoutes.signUp),
                                      style: Theme.of(context).iconButtonTheme.style,
                                      child: Text(l.nFrontSettings('signUp')),
                                    ),
                            ),
                          ),
                        ],
                      );
                    }),

                    const SizedBox(height: EasyRSizes.spaceBtwSections * 2),

                    FutureBuilder<PackageInfo>(
                      future: PackageInfo.fromPlatform(),
                      builder: (context, snapshot) {
                        if (snapshot.hasData) {
                          final packageInfo = snapshot.data!;
                          return Text(
                            '${l.nFrontSettings('appVersion')}: ${packageInfo.version} (${l.nFrontSettings('build')}: ${packageInfo.buildNumber})',
                          );
                        }
                        return const CircularProgressIndicator();
                      },
                    ),
                    const SizedBox(height: EasyRSizes.spaceBtwSections / 4),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
    });
  }

  void _showCurrencyPicker(BuildContext context, ProfilesController controller, AppLocalizations l) {
    Get.bottomSheet(
      Material(
        color: EasyRHelperFunctions.isDarkMode(context) ? EasyRColors.darkGrey : EasyRColors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(EasyRSizes.cardRadiusLg)),
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.nFrontProfile('selectCurrency'), style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              ...EasyRCurrencies.supported.map((currency) => ListTile(
                title: Text(currency),
                trailing: Obx(() => controller.preferredCurrency.value == currency
                    ? Icon(Icons.check, color: EasyRColors.primary)
                    : const SizedBox.shrink()),
                onTap: () {
                  controller.updatePreferredCurrency(currency);
                  Get.back();
                },
              )),
            ],
          ),
        ),
      ),
    );
  }

  void _showLanguagePicker(BuildContext context, ProfilesController controller, AppLocalizations l) {
    final languages = [
      {'code': 'en', 'label': l.nFrontProfile('english')},
      {'code': 'fr', 'label': l.nFrontProfile('french')},
      {'code': 'af', 'label': l.nFrontProfile('af')},
      {'code': 'sw', 'label': l.nFrontProfile('sw')},
      {'code': 'es', 'label': l.nFrontProfile('es')},
      {'code': 'de', 'label': l.nFrontProfile('de')},
      {'code': 'ha', 'label': l.nFrontProfile('ha')},
      {'code': 'ig', 'label': l.nFrontProfile('ig')},
      {'code': 'yo', 'label': l.nFrontProfile('yo')},
      {'code': 'zu', 'label': l.nFrontProfile('zu')},
      {'code': 'xh', 'label': l.nFrontProfile('xh')},
      {'code': 'sn', 'label': l.nFrontProfile('sn')},
      {'code': 'so', 'label': l.nFrontProfile('so')},
      {'code': 'rw', 'label': l.nFrontProfile('rw')},
      {'code': 'ln', 'label': l.nFrontProfile('ln')},
      {'code': 'lns', 'label': l.nFrontProfile('lns')},
    ];
    Get.bottomSheet(
      Material(
        color: EasyRHelperFunctions.isDarkMode(context) ? EasyRColors.darkGrey : EasyRColors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(EasyRSizes.cardRadiusLg)),
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.nFrontProfile('selectLanguage'), style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              ...languages.map((lang) => ListTile(
                title: Text(lang['label']!),
                trailing: Obx(() => controller.preferredLanguage.value == lang['code']
                    ? Icon(Icons.check, color: EasyRColors.primary)
                    : const SizedBox.shrink()),
                onTap: () {
                  controller.updatePreferredLanguage(lang['code']!);
                  Get.back();
                },
              )),
            ],
          ),
        ),
      ),
    );
  }
}

class _BiometricToggle extends StatefulWidget {
  const _BiometricToggle();

  @override
  State<_BiometricToggle> createState() => _BiometricToggleState();
}

class _BiometricToggleState extends State<_BiometricToggle> {
  final _service = sl<BiometricService>();
  late bool _enabled;
  bool _available = false;

  @override
  void initState() {
    super.initState();
    _enabled = _service.isEnabled;
    _service.canAuthenticate().then((v) {
      if (mounted) setState(() => _available = v);
    });
  }

  Future<void> _onChanged(bool value) async {
    if (value) {
      final ctx = Get.context;
      final reason = ctx != null
          ? AppLocalizations.of(ctx)!.nFrontSettings('biometricConfirmEnable')
          : 'Confirm to enable biometric sign-in';
      final ok = await _service.authenticate(reason: reason);
      if (!ok) return;
    }
    await _service.setEnabled(value);
    if (mounted) setState(() => _enabled = value);
  }

  @override
  Widget build(BuildContext context) {
    if (!_available) return const SizedBox.shrink();
    final l = AppLocalizations.of(context)!;
    return SwitchListTile(
      value: _enabled,
      onChanged: _onChanged,
      secondary: const Icon(Iconsax.finger_scan),
      title: Text(l.nFrontSettings('biometricSignIn')),
      subtitle: Text(l.nFrontSettings('biometricSignInSub')),
      tileColor: Colors.transparent,
    );
  }
}

class LogoutWidget extends StatelessWidget {
  const LogoutWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return BlocConsumer<AuthBloc, AuthState>(
      builder: (context, state) {
        return ElevatedButton(
          onPressed: () {
            context.read<AuthBloc>().add(AuthSignOut());
            Get.offAllNamed(BaseRoutes.login);
          },
          style: Theme.of(context).iconButtonTheme.style,
          child: Text(l.nFrontSettings('logout')),
        );
      },
      listener: (context, state) {},
    );
  }
}
