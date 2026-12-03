import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/features/shop/controllers/coupon/edit_coupon_controller.dart';
import 'package:easyriz/features/shop/models/coupon_model.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class EditCouponForm extends StatelessWidget {
  const EditCouponForm({super.key, required this.coupon});
  final CouponModel coupon;

  @override
  Widget build(BuildContext context) {
    final c = Get.put(EditCouponController())..init(coupon);
    return EasyRoundedContainer(
      width: 560,
      padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
      child: Form(
        key: c.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: EasyRSizes.sm),
            Text('Edit Coupon', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: EasyRSizes.spaceBtwSections),

            TextFormField(
              controller: c.code,
              textCapitalization: TextCapitalization.characters,
              validator: (v) => EasyRValidator.validateEmptyText('Code', v),
              decoration: const InputDecoration(
                labelText: 'Coupon Code',
                prefixIcon: Icon(Iconsax.ticket_discount),
              ),
            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),

            Obx(() => DropdownButtonFormField<String>(
              initialValue: c.discountType.value,
              decoration: const InputDecoration(labelText: 'Discount Type', prefixIcon: Icon(Iconsax.percentage_square)),
              items: const [
                DropdownMenuItem(value: 'percentage', child: Text('Percentage (%)')),
                DropdownMenuItem(value: 'fixed', child: Text('Fixed Amount')),
              ],
              onChanged: (v) => c.discountType.value = v!,
            )),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),

            TextFormField(
              controller: c.discountValue,
              keyboardType: TextInputType.number,
              validator: (v) => EasyRValidator.validateEmptyText('Discount Value', v),
              decoration: const InputDecoration(labelText: 'Value', prefixIcon: Icon(Iconsax.money)),
            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),

            Obx(() => c.discountType.value == 'percentage'
                ? Column(children: [
                    TextFormField(
                      controller: c.maxDiscountAmount,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Max Discount Amount (optional cap)',
                        prefixIcon: Icon(Iconsax.maximize),
                      ),
                    ),
                    const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                  ])
                : const SizedBox()),

            TextFormField(
              controller: c.minOrderAmount,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Minimum Order Amount (0 = none)',
                prefixIcon: Icon(Iconsax.shopping_bag),
              ),
            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),

            Row(children: [
              Expanded(
                child: TextFormField(
                  controller: c.maxUses,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Max Total Uses (optional)', prefixIcon: Icon(Iconsax.people)),
                ),
              ),
              const SizedBox(width: EasyRSizes.spaceBtwInputFields),
              Expanded(
                child: TextFormField(
                  controller: c.maxUsesPerUser,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Max Uses Per User (optional)', prefixIcon: Icon(Iconsax.profile_circle)),
                ),
              ),
            ]),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),

            Obx(() => Material(
              color: Colors.transparent,
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Iconsax.calendar),
                title: Text(c.expiresAt.value != null
                    ? 'Expires: ${c.expiresAt.value!.toLocal().toString().split(' ')[0]}'
                    : 'No expiry date'),
                trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                  TextButton(
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: c.expiresAt.value ?? DateTime.now().add(const Duration(days: 30)),
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
                      );
                      if (picked != null) c.expiresAt.value = picked;
                    },
                    child: const Text('Pick date'),
                  ),
                  if (c.expiresAt.value != null)
                    IconButton(
                      icon: const Icon(Icons.clear, size: 16),
                      onPressed: () => c.expiresAt.value = null,
                    ),
                ]),
              ),
            )),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),

            if (c.isAdmin) ...[
              TextFormField(
                controller: c.applicableShopId,
                decoration: const InputDecoration(
                  labelText: 'Restrict to Shop (user ID, optional)',
                  hintText: 'Leave blank for any shop',
                  prefixIcon: Icon(Iconsax.shop),
                ),
              ),
              const SizedBox(height: EasyRSizes.spaceBtwInputFields),
            ],

            TextFormField(
              controller: c.applicableProductIds,
              decoration: const InputDecoration(
                labelText: 'Restrict to Product IDs (comma-separated, optional)',
                prefixIcon: Icon(Iconsax.box),
              ),
            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),

            TextFormField(
              controller: c.applicableCategoryIds,
              decoration: const InputDecoration(
                labelText: 'Restrict to Category IDs (comma-separated, optional)',
                prefixIcon: Icon(Iconsax.category),
              ),
            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),

            Obx(() => Material(
              color: Colors.transparent,
              child: SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Active'),
                value: c.isActive.value,
                onChanged: (v) => c.isActive.value = v,
              ),
            )),
            const SizedBox(height: EasyRSizes.spaceBtwSections),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: c.updateCoupon,
                child: const Text('Save Changes'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
