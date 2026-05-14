import 'package:easyriz/common/widgets/appbar/loader.dart';
import 'package:easyriz/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:easyriz/features/auth/presentation/widgets/auth_button.dart';
import 'package:easyriz/features/auth/presentation/widgets/auth_field.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart' as gt;
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/constants/text_strings.dart';

class UpdatingPasswdForm extends StatefulWidget {
  const UpdatingPasswdForm({
    super.key,
  });

  @override
  State<UpdatingPasswdForm> createState() => _UpdatingPasswdFormState();
}

class _UpdatingPasswdFormState extends State<UpdatingPasswdForm> {
  final formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  final repeatPasswordController = TextEditingController();

  @override
  void dispose() {
    passwordController.dispose();
    repeatPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.all(0.0),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if(state is AuthFailure) {
            EasyRLoaders.errorSnackBar(title: AppLocalizations.of(context)!.error, message: AppLocalizations.of(gt.Get.context!)!.createItemError);
          } else if(state is AuthSuccess) {
            EasyRLoaders.successSnackBar(title: AppLocalizations.of(context)!.success, message: AppLocalizations.of(gt.Get.context!)!.createSuccess);
            //gt.Get.toNamed(BaseRoutes.login);
            gt.Get.offAllNamed(BaseRoutes.appHome);
          }
        },      
        builder: (context, state) {
      
          if(state is AuthLoading) {
            return const Loader();
          }      
          return Column(
          // mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(onPressed: () => gt.Get.back, icon: const Icon(Iconsax.arrow_left)),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              Text(EasyRTexts.forgetPasswordTitle, style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              Text(EasyRTexts.forgetPasswordSubTitle, style: Theme.of(context).textTheme.labelMedium),
              const SizedBox(height: EasyRSizes.spaceBtwSections * 0.6),
          
              Form(
                key: formKey,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: EasyRSizes.spaceBtwSections),
                  child: Column(
                    children: [
                      // TextFormField(
                      //   controller: emailController,
                      //   validator: (value) => EasyRValidator.validateEmail(value),
                      //   decoration: const InputDecoration(
                      //     labelText: EasyRTexts.email,
                      //     prefixIcon: Icon(Iconsax.direct)
                      //   ),
                      // )
                     
                      AuthField(prefixIcon: const Icon(Iconsax.security), labelText: EasyRTexts.password, controller: passwordController, isObscureText: true),
                      const SizedBox(height: EasyRSizes.spaceBtwSections),
                      AuthField(prefixIcon: const Icon(Iconsax.security), labelText: 'Repeat ${EasyRTexts.password}', controller: repeatPasswordController, isObscureText: true),
      
                      const SizedBox(height: EasyRSizes.spaceBtwSections),
                      AuthButton(
                        buttonText: EasyRTexts.submit,
                        onPressed: () {
                          //debugPrint('Forgot button pressed');
                          if (formKey.currentState!.validate() && passwordController.text.trim().toLowerCase() == repeatPasswordController.text.trim().toLowerCase()) {
                            //debugPrint('Update Validate is true');
                            context.read<AuthBloc>().add(
                                  AuthUpdatePassword(
                                    password:
                                        passwordController.text.trim().toLowerCase()
                                  ),
                                );
                          }
                        },
                      ),
      
                    ],
                  ),
                ),
              ),
            ]
          );
        }
      ),
    );
  }
}