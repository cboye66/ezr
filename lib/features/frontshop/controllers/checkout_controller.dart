import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/texts/section_heading.dart';
import 'package:easyriz/features/shop/models/payment_method/payment_method_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class CheckoutController extends GetxController {
  static CheckoutController get instance => sl();

  final Rx<PaymentMethodModel> selectedPaymentMethod = PaymentMethodModel.empty().obs;

  @override
  void onInit() {
    selectedPaymentMethod.value = PaymentMethodModel(name: 'Cash-on-Delivery', image: EasyRImages.defaultImage);

    super.onInit();
  }

  Future<dynamic> selectPaymentMethod(BuildContext context) {

    return showModalBottomSheet(
      context: context, 
      builder: (_) => SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(EasyRSizes.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const EasyRSectionHeading(title: 'Select Payment Method'),
              const SizedBox(height: EasyRSizes.spaceBtwSections,),
              EasyRPaymentTile(paymentMethod: PaymentMethodModel(name: 'Cash-On-Delivey', image: EasyRImages.cashXaf),),
              const SizedBox(height: EasyRSizes.spaceBtwItems/2),
              EasyRPaymentTile(paymentMethod: PaymentMethodModel(name: 'MTN MoMo', image: EasyRImages.mtnMomo),),
              const SizedBox(height: EasyRSizes.spaceBtwItems/2),
              EasyRPaymentTile(paymentMethod: PaymentMethodModel(name: 'Orange MoMo', image: EasyRImages.orangeMo),),
              const SizedBox(height: EasyRSizes.spaceBtwItems/2),
              // EasyRPaymentTile(paymentMethod: PaymentMethodModel(name: 'PayPal', image: EasyRImages.paypal),),
              // const SizedBox(height: EasyRSizes.spaceBtwItems/2),
              // EasyRPaymentTile(paymentMethod: PaymentMethodModel(name: 'MasterCard', image: EasyRImages.masterCard),),
              // const SizedBox(height: EasyRSizes.spaceBtwItems/2),
              // EasyRPaymentTile(paymentMethod: PaymentMethodModel(name: 'VISA', image: EasyRImages.visa),),
              // const SizedBox(height: EasyRSizes.spaceBtwItems/2),
              // EasyRPaymentTile(paymentMethod: PaymentMethodModel(name: 'Apple Pay', image: EasyRImages.applePay),),
              // const SizedBox(height: EasyRSizes.spaceBtwItems/2),
              // EasyRPaymentTile(paymentMethod: PaymentMethodModel(name: 'Google Pay', image: EasyRImages.googlePay),),
              // const SizedBox(height: EasyRSizes.spaceBtwItems/2),
              const SizedBox(height: EasyRSizes.spaceBtwSections,),
            ],
          )
        )
      )
    );
  }
}

class EasyRPaymentTile extends StatelessWidget {
  const EasyRPaymentTile({super.key, required this.paymentMethod});

  final PaymentMethodModel paymentMethod;
  @override
  Widget build(BuildContext context) {
    final controller = CheckoutController.instance;
    return ListTile(
      contentPadding: const EdgeInsets.all(0),
      onTap: () {
        controller.selectedPaymentMethod.value = paymentMethod;
        Get.back();
      },
      leading: EasyRoundedContainer(
        width: 40,
        height: 40,
        backgroundColor: EasyRHelperFunctions.isDarkMode(context) ? EasyRColors.light : EasyRColors.white,
        padding: const EdgeInsets.all(EasyRSizes.sm),
        child: Image(image: AssetImage(paymentMethod.image), fit: BoxFit.contain)
      ),
      title: Text(paymentMethod.name),
      trailing: const Icon(Iconsax.arrow_right_34),
    );
  }
}