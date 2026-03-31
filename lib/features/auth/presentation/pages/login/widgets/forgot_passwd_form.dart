import 'package:easyriz/common/widgets/appbar/loader.dart';
import 'package:easyriz/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:easyriz/features/auth/presentation/widgets/auth_button.dart';
import 'package:easyriz/features/auth/presentation/widgets/auth_field.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart' as gt;
import 'package:iconsax/iconsax.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/constants/text_strings.dart';

class ForgotPasswdForm extends StatefulWidget {
  const ForgotPasswdForm({
    super.key,
  });

  @override
  State<ForgotPasswdForm> createState() => _ForgotPasswdFormState();
}

class _ForgotPasswdFormState extends State<ForgotPasswdForm> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(0.0),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if(state is AuthFailure) {
            // showSnackBar(context, state.message);
            EasyRLoaders.errorSnackBar(title: AppLocalizations.of(context)!.error, message: AppLocalizations.of(gt.Get.context!)!.createItemError);
          } else if(state is AuthSuccess) {
            EasyRLoaders.successSnackBar(title: AppLocalizations.of(context)!.success, message: AppLocalizations.of(gt.Get.context!)!.createSuccess);
            //gt.Get.toNamed(BaseRoutes.appHome);
            gt.Get.offAllNamed(BaseRoutes.verifyEmail, parameters: {'passChange': 'true', 'email': emailController.text.trim()});
          } else if(state is AuthInitial) {
            EasyRLoaders.successSnackBar(title: AppLocalizations.of(context)!.success, message: AppLocalizations.of(gt.Get.context!)!.createSuccess);
            //gt.Get.toNamed(BaseRoutes.resetPasswd, parameters: {'email': emailController.text.trim()});
            gt.Get.offAllNamed(BaseRoutes.verifyEmail, parameters: {'passChange': 'true', 'email': emailController.text.trim()});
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
                      AuthField(prefixIcon: const Icon(Iconsax.message_square), labelText: EasyRTexts.email, controller: emailController, hintText: EasyRTexts.email, isEmailField: true),
      
                      const SizedBox(height: EasyRSizes.spaceBtwSections),
                      AuthButton(
                        buttonText: EasyRTexts.submit,
                        onPressed: () {
                          //debugPrint('Forgot button pressed');
                          if (formKey.currentState!.validate()) {
                            //debugPrint('Forgot Validate is true');
                            context.read<AuthBloc>().add(
                                  AuthForgotPassword(
                                    email:
                                        emailController.text.trim().toLowerCase()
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