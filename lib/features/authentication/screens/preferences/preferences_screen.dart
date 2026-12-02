import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/currencies.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PreferencesScreen extends StatelessWidget {
  const PreferencesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ProfilesController.instance;
    final l = AppLocalizations.of(context)!;
    final dark = EasyRHelperFunctions.isDarkMode(context);

    final languages = [
      {'code': 'en', 'label': l.nFrontProfile('english')},
      {'code': 'fr', 'label': l.nFrontProfile('french')},
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: EasyRSizes.spaceBtwSections),

              // Logo
              Center(
                child: Image.asset(
                  dark ? EasyRImages.whiteAppLogo : EasyRImages.darkAppLogo,
                  height: 60,
                ),
              ),
              const SizedBox(height: EasyRSizes.spaceBtwSections),

              Text('Set your preferences',
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: EasyRSizes.sm),
              Text('You can change these at any time in Settings.',
                  style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: EasyRSizes.spaceBtwSections),

              // Currency
              Text(l.nFrontProfile('currency'),
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              Obx(() => Column(
                children: EasyRCurrencies.supported.map((currency) => _OptionTile(
                  label: currency,
                  selected: controller.preferredCurrency.value == currency,
                  onTap: () => controller.updatePreferredCurrency(currency, silent: true),
                )).toList(),
              )),
              const SizedBox(height: EasyRSizes.spaceBtwSections),

              // Language
              Text(l.nFrontProfile('language'),
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              Obx(() => Column(
                children: languages.map((lang) => _OptionTile(
                  label: lang['label']!,
                  selected: controller.preferredLanguage.value == lang['code'],
                  onTap: () => controller.updatePreferredLanguage(lang['code']!, silent: true),
                )).toList(),
              )),
              const SizedBox(height: EasyRSizes.spaceBtwSections * 2),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Get.offAllNamed(BaseRoutes.login),
                  child: Text(l.confirm),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: EasyRSizes.spaceBtwItems / 2),
        padding: const EdgeInsets.symmetric(
          horizontal: EasyRSizes.md,
          vertical: EasyRSizes.sm + 2,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(EasyRSizes.borderRadiusMd),
          border: Border.all(
            color: selected ? EasyRColors.primary : EasyRColors.grey.withValues(alpha: 0.4),
            width: selected ? 2 : 1,
          ),
          color: selected
              ? EasyRColors.primary.withValues(alpha: 0.08)
              : Colors.transparent,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(label,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                      )),
            ),
            if (selected)
              const Icon(Icons.check_circle, color: EasyRColors.primary, size: 20),
          ],
        ),
      ),
    );
  }
}
