import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/data/repositories/setting/setting_repository.dart';
import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/features/shop/controllers/user/user_controller.dart';
import 'package:easyriz/features/shop/models/users/user_model.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../../l10n/app_localizations.dart';

class CustomerInfo extends StatelessWidget {
  const CustomerInfo({super.key, required this.customer});
  final UserModel customer;

  @override
  Widget build(BuildContext context) {
    return EasyRoundedContainer(
      padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppLocalizations.of(context)!.nCustomers('details'),
              style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: EasyRSizes.spaceBtwSections),
          Row(
            children: [
              EasyRoundedImage(
                padding: 0,
                backgroundColor: EasyRColors.primaryBackground,
                image: customer.profilePicture != null
                    ? customer.profilePicture
                    : EasyRImages.user,
                imageType: customer.profilePicture != null
                    ? ImageType.network
                    : ImageType.asset,
              ),
              const SizedBox(width: EasyRSizes.spaceBtwSections),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      customer.fullName,
                      style: Theme.of(context).textTheme.titleLarge,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    Text(
                      customer.email,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: EasyRSizes.spaceBtwSections),
          Row(
            children: [
              SizedBox(
                  width: 120,
                  child: Text(AppLocalizations.of(context)!.nProfiles('uname'))),
              const Text(':'),
              const SizedBox(width: EasyRSizes.spaceBtwItems / 2),
              Expanded(
                  child: Text(customer.username,
                      style: Theme.of(context).textTheme.titleMedium)),
            ],
          ),
          const SizedBox(height: EasyRSizes.spaceBtwItems),
          Row(
            children: [
              SizedBox(
                  width: 120,
                  child: Text(AppLocalizations.of(context)!.nCustomers('phone'))),
              const Text(':'),
              const SizedBox(width: EasyRSizes.spaceBtwItems / 2),
              Expanded(
                  child: Text(customer.phoneNumber,
                      style: Theme.of(context).textTheme.titleMedium)),
            ],
          ),
          const SizedBox(height: EasyRSizes.spaceBtwItems),
          const Divider(),
          const SizedBox(height: EasyRSizes.spaceBtwItems),
          _RoleChipSelector(customer: customer),
          const SizedBox(height: EasyRSizes.spaceBtwItems),
          const Divider(),
          const SizedBox(height: EasyRSizes.spaceBtwItems),
          Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Last Order',
                        style: Theme.of(context).textTheme.titleLarge),
                    const Text('7 Days Ago, #[32de4]'),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Average Order Value',
                        style: Theme.of(context).textTheme.titleLarge),
                    Text('${SettingsController.instance.settings.value.currency} 248.23'),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: EasyRSizes.spaceBtwItems),
          Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Registered',
                        style: Theme.of(context).textTheme.titleLarge),
                    Text(customer.formattedCreatedAt),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Email Marketing',
                        style: Theme.of(context).textTheme.titleLarge),
                    const Text('Subscribed'),
                  ],
                ),
              ),
            ],
          ),
          if (customer.userRole == UserRole.editor) ...[
            const SizedBox(height: EasyRSizes.spaceBtwSections),
            const Divider(),
            const SizedBox(height: EasyRSizes.spaceBtwItems),
            _ShopActiveToggle(userId: customer.id ?? ''),
          ],
        ],
      ),
    );
  }
}

class _RoleChipSelector extends StatefulWidget {
  const _RoleChipSelector({required this.customer});
  final UserModel customer;

  @override
  State<_RoleChipSelector> createState() => _RoleChipSelectorState();
}

class _RoleChipSelectorState extends State<_RoleChipSelector> {
  late UserRole _selected;
  bool _saving = false;

  static const _selectableRoles = [UserRole.editor, UserRole.viewer];

  Color _chipColor(UserRole role) => switch (role) {
        UserRole.admin  => EasyRColors.primary,
        UserRole.editor => Colors.orange,
        UserRole.viewer => EasyRColors.darkerGrey,
      };

  @override
  void initState() {
    super.initState();
    _selected = widget.customer.userRole;
  }

  Future<void> _select(UserRole role) async {
    if (role == _selected || _saving) return;
    setState(() { _selected = role; _saving = true; });
    try {
      await CustomerController.instance.updateUserRole(widget.customer, role);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isAdmin = widget.customer.userRole == UserRole.admin;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppLocalizations.of(context)!.nProfiles('status'),
            style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: EasyRSizes.spaceBtwItems / 2),
        if (isAdmin)
          Chip(
            label: Text(UserRole.admin.name),
            backgroundColor: _chipColor(UserRole.admin).withValues(alpha: 0.1),
            side: BorderSide(color: _chipColor(UserRole.admin).withValues(alpha: 0.4)),
            labelStyle: TextStyle(color: _chipColor(UserRole.admin), fontWeight: FontWeight.w500),
          )
        else
          Wrap(
            spacing: EasyRSizes.spaceBtwItems / 2,
            children: _selectableRoles.map((role) {
              final selected = _selected == role;
              final color = _chipColor(role);
              return ChoiceChip(
                label: Text(role.name),
                selected: selected,
                onSelected: _saving ? null : (_) => _select(role),
                selectedColor: color.withValues(alpha: 0.15),
                side: BorderSide(color: selected ? color : color.withValues(alpha: 0.3)),
                labelStyle: TextStyle(
                  color: selected ? color : color.withValues(alpha: 0.6),
                  fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                ),
              );
            }).toList(),
          ),
      ],
    );
  }
}

class _ShopActiveToggle extends StatefulWidget {
  const _ShopActiveToggle({required this.userId});
  final String userId;

  @override
  State<_ShopActiveToggle> createState() => _ShopActiveToggleState();
}

class _ShopActiveToggleState extends State<_ShopActiveToggle> {
  bool _isActive = true;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final repo = Get.put(SettingsRepository());
    final settings = await repo.getSettingsByUserId(widget.userId);
    if (mounted) {
      setState(() {
        _isActive = settings.isActive;
        _loading = false;
      });
    }
  }

  Future<void> _toggle(bool value) async {
    setState(() => _loading = true);
    try {
      final repo = Get.put(SettingsRepository());
      await repo.setShopActive(widget.userId, value);
      if (mounted) setState(() { _isActive = value; _loading = false; });
      EasyRLoaders.successSnackBar(
        title: AppLocalizations.of(Get.context!)!.success,
        message: AppLocalizations.of(Get.context!)!.updateSuccess,
      );
    } catch (e) {
      if (mounted) setState(() => _loading = false);
      EasyRLoaders.errorSnackBar(
        title: AppLocalizations.of(Get.context!)!.error,
        message: AppLocalizations.of(Get.context!)!.updateItemError,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        _isActive ? l10n.nSettings('shopActive') : l10n.nSettings('shopInactive'),
        style: Theme.of(context).textTheme.titleMedium,
      ),
      subtitle: Text(
        l10n.nSettings('shopActiveDescription'),
        style: Theme.of(context).textTheme.bodySmall,
      ),
      value: _isActive,
      onChanged: _loading ? null : _toggle,
    );
  }
}
