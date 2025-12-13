
import 'package:get/get.dart' as gt;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:easyriz/common/widgets/appbar/loader.dart';
import 'package:easyriz/features/auth/presentation/widgets/auth_button.dart';
import 'package:easyriz/features/auth/presentation/widgets/auth_field.dart';
import 'package:easyriz/common/snackbar/show_snackbar.dart';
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
            showSnackBar(context, state.message);
          } else if(state is AuthSuccess) {
            gt.Get.toNamed(BaseRoutes.landing);
            //gt.Get.off(() => const SearchResultsPage(), transition: gt.Transition.fade, duration: const Duration(seconds: 1));
            //gt.Get.off(() => const CaratasLand(), transition: gt.Transition.fade, duration: const Duration(seconds: 1));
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
                  //const SizedBox(height: EasyRSizes.spaceBtwSections),
                  AuthField(prefixIcon: const Icon(Iconsax.direct), labelText: EasyRTexts.email, controller: emailController),
                  // TextFormField(
                  //   decoration: const InputDecoration(
                  //     prefixIcon: Icon(Iconsax.direct),
                  //     labelText: EasyRTexts.email,
                  //     border: OutlineInputBorder(),
                  //   ),
                  // ),
                  const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                  AuthField(prefixIcon: const Icon(Iconsax.security), labelText: EasyRTexts.password, controller: passwordController, isObscureText: true),
                  // TextFormField(
                  //   obscureText: true,
                  //   decoration: const InputDecoration(
                  //     prefixIcon: Icon(Iconsax.security),
                  //     labelText: EasyRTexts.password,
                  //     suffixIcon: Icon(Iconsax.eye_slash),
                  //     border: OutlineInputBorder(),
                  //   ),
                  // ),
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
                  // SizedBox(
                  //   child: ElevatedButton(
                  //     onPressed: () {},
                  //     style: ElevatedButton.styleFrom(
                  //       minimumSize: const Size.fromHeight(50),
                  //     ),
                  //     child: const Text(EasyRTexts.signIn),
                  //   ),
                  // ),
                  AuthButton(
                    buttonText: EasyRTexts.signIn,
                    onPressed: () {
                      debugPrint('SignIn button pressed');
                      if (formKey.currentState!.validate()) {
                        debugPrint('Validate is true');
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
                      gt.Get.toNamed(BaseRoutes.landing);
                      //  gt.Get.toNamed(BaseRoutes.landing, transition: gt.Transition.fade, duration: const Duration(seconds: 1));
                    },
                    child: RichText(
                      text: TextSpan(
                          text: "Don't have an account? ",
                          style: Theme.of(context).textTheme.titleMedium,
                          children: [
                            TextSpan(
                              text: "SignUp",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    //color: ColorPalette.gradient2,
                                    fontWeight: FontWeight.bold,
                                  ),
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
