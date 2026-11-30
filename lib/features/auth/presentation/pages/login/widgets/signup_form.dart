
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

class EasyRSignUpForm extends StatefulWidget {
  const EasyRSignUpForm({
    super.key,
  });

  @override
  State<EasyRSignUpForm> createState() => _EasyRSignUpFormState();
}

class _EasyRSignUpFormState extends State<EasyRSignUpForm> {
  final formKey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final policyController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    usernameController.dispose();
    policyController.dispose();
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
            EasyRLoaders.errorSnackBar(title: AppLocalizations.of(gt.Get.context!)!.error, message: AppLocalizations.of(gt.Get.context!)!.createItemError);
          } else if(state is AuthSuccess) {
            EasyRLoaders.successSnackBar(title: AppLocalizations.of(gt.Get.context!)!.success, message: AppLocalizations.of(gt.Get.context!)!.createSuccess);
            gt.Get.offAllNamed(BaseRoutes.verifyEmail, arguments: emailController.text.trim().toLowerCase());
            //gt.Get.toNamed(BaseRoutes.verifyEmail, arguments: emailController.text.trim().toLowerCase());
          }
        },
        builder: (context, state) {
          if(state is AuthLoading) {
            return const Loader();
          }
          return Form(
            key: formKey,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                  vertical: EasyRSizes.spaceBtwSections),
              child: Column(
                children: [
                  const SizedBox(height: EasyRSizes.spaceBtwSections / 2),
                  AuthField(prefixIcon: const Icon(Iconsax.user_octagon), labelText: EasyRTexts.username, controller: usernameController, hintText: EasyRTexts.username),
                  const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                  AuthField(prefixIcon: const Icon(Iconsax.message_square), labelText: EasyRTexts.email, controller: emailController, hintText: EasyRTexts.email, isEmailField: true),

                  const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                  AuthField(prefixIcon: const Icon(Iconsax.security), labelText: EasyRTexts.password, controller: passwordController, isObscureText: true, hintText: EasyRTexts.password),

                  const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                  CheckboxField(
                    title: GestureDetector(
                      onTap: () {
                        gt.Get.toNamed(BaseRoutes.policy);
                      },                      
                      child: RichText(
                        text: TextSpan(
                          text: "Confirm that you have read and accept our ",
                          style: Theme.of(context).textTheme.titleMedium,
                          children: [
                            TextSpan(
                              text: "Privacy policy.",
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: EasyRColors.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            )
                          ]
                        ),
                      ),
                    ),
                    validator: (value) => value == true ? null : "Please read and accept the privacy policy",
                  ),
 
                  const SizedBox(height: EasyRSizes.spaceBtwSections),

                  AuthButton(
                    buttonText: EasyRTexts.signUp,
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        context.read<AuthBloc>().add(
                          AuthSignUp(
                            email: emailController.text.trim().toLowerCase(),
                            username: usernameController.text.trim(),
                            password: passwordController.text.trim(),
                          ),
                        );
                      }
                    },
                  ),
                  const SizedBox(height: EasyRSizes.spaceBtwItems),
                  Row(children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text('or', style: Theme.of(context).textTheme.bodySmall),
                    ),
                    const Expanded(child: Divider()),
                  ]),
                  const SizedBox(height: EasyRSizes.spaceBtwItems),
                  OutlinedButton.icon(
                    onPressed: () => context.read<AuthBloc>().add(AuthSignInWithGoogle()),
                    icon: Image.asset('assets/icons/google_logo.png', height: 22),
                    label: const Text('Sign up with Google'),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                    ),
                  ),
                  const SizedBox(height:  EasyRSizes.spaceBtwSections * 2),
                  GestureDetector(
                    onTap: () {
                      gt.Get.toNamed(BaseRoutes.login);
                    },
                    child: RichText(
                      text: TextSpan(
                          text: "Already have an account? ",
                          style: Theme.of(context).textTheme.titleMedium,
                          children: [
                            TextSpan(
                              text: "Sign In",
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: EasyRColors.primary,
                                fontWeight: FontWeight.bold,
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
                              text: "App Menu",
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
