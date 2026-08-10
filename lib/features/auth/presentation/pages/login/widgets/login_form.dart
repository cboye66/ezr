
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:get/get.dart' as gt;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:easyriz/common/widgets/appbar/loader.dart';
import 'package:easyriz/features/auth/presentation/widgets/auth_button.dart';
import 'package:easyriz/features/auth/presentation/widgets/auth_field.dart';
import 'package:easyriz/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/constants/text_strings.dart';

class EasyRLoginForm extends StatefulWidget {
  const EasyRLoginForm({
    super.key,
  });

  @override
  State<EasyRLoginForm> createState() => _EasyRLoginFormState();
}

class _EasyRLoginFormState extends State<EasyRLoginForm> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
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
            if(state.message == "Email not confirmed") {
              gt.Get.offAllNamed(BaseRoutes.verifyEmail, arguments:  emailController.text.trim().toLowerCase());
            } else {
              //print(state.message);
              EasyRLoaders.errorSnackBar(title: AppLocalizations.of(context)!.error, message: AppLocalizations.of(gt.Get.context!)!.fetchDataError);
            }
          } else if(state is AuthSuccess) {
            gt.Get.offAllNamed(BaseRoutes.appHome);
          }
        },
        builder: (context, state) {
          if(state is AuthLoading) {
            return const Loader();
          }
          return Form(
            key: formKey,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: EasyRSizes.spaceBtwSections),
              child: Column(
                children: [
                  //const SizedBox(height: EasyRSizes.spaceBtwSections),
                  AuthField(prefixIcon: const Icon(Iconsax.message_square), labelText: EasyRTexts.email, controller: emailController, hintText: EasyRTexts.email, isEmailField: true),

                  const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                  AuthField(prefixIcon: const Icon(Iconsax.security), labelText: EasyRTexts.password, controller: passwordController, isObscureText: true, hintText: EasyRTexts.password),

                  const SizedBox(height: EasyRSizes.spaceBtwInputFields / 2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Checkbox(value: false, onChanged: (value) {}),
                          const Text(EasyRTexts.rememberMe),
                        ],
                      ),
                      TextButton(
                        onPressed: () => gt.Get.toNamed(BaseRoutes.forgotPasswd),
                        child: const Text(EasyRTexts.forgetPassword),
                      ),
                    ],
                  ),
                  const SizedBox(height: EasyRSizes.spaceBtwSections),
                  AuthButton(
                    buttonText: EasyRTexts.signIn,
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        context.read<AuthBloc>().add(
                              AuthSignIn(
                                email:
                                    emailController.text.trim().toLowerCase(),
                                password: passwordController.text.trim(),
                              ),
                            );
                      }
                    },
                  ),
                  const SizedBox(height:  EasyRSizes.spaceBtwSections * 2),
                  GestureDetector(
                    onTap: () {
                      // Navigator.push(
                      //   context,
                      //   SignUpPage.route(),
                      // );
                      gt.Get.toNamed(BaseRoutes.signUp);
                      //  gt.Get.toNamed(BaseRoutes.landing, transition: gt.Transition.fade, duration: const Duration(seconds: 1));
                    },
                    child: RichText(
                      text: TextSpan(
                          text: "Don't have an account? ",
                          style: Theme.of(context).textTheme.titleMedium,
                          children: [
                            TextSpan(
                              text: "Sign Up",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    //color: ColorPalette.gradient2,
                                    fontWeight: FontWeight.bold,
                                    color: EasyRColors.primary
                                  ),
                            )
                          ]),
                    ),
                  ),
                  const SizedBox(height:  EasyRSizes.spaceBtwSections),
                  GestureDetector(
                    onTap: () {
                      gt.Get.toNamed(BaseRoutes.appHome);
                    },
                    child: RichText(
                      text: TextSpan(
                          text: "Go to ",
                          style: Theme.of(context).textTheme.titleMedium,
                          children: [
                            TextSpan(
                              text: "home page",
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: EasyRColors.primary,
                                fontWeight: FontWeight.bold,                              ),
                            )
                          ]),
                    ),
                  ),                                                     
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
