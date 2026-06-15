import 'package:easyriz/common/widgets/appbar/loader.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart' as gt;
import 'package:pinput/pinput.dart';

class VerificationPin extends StatefulWidget {
  const VerificationPin({super.key});

  @override
  State<VerificationPin> createState() => _VerificationPinState();
}

class _VerificationPinState extends State<VerificationPin> {
  String email = gt.Get.arguments ?? '';
  final String passChange = gt.Get.parameters['passChange'] ?? '';
  
  @override
  Widget build(BuildContext context) {
    email = passChange == 'true' ? gt.Get.parameters['email'] ?? '' : gt.Get.arguments ?? '';
    // print("Verifier $passChange");
    final defaultPinTheme = PinTheme(
      width: 40,
      height: 46,
      textStyle: const TextStyle(
        color: EasyRColors.white,
        fontSize: 26,
        fontWeight: FontWeight.bold
      ),
      decoration: BoxDecoration(
        color: EasyRColors.primary,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.transparent)
      )
    );
    return Padding(
      padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if(state is AuthFailure) {
            // showSnackBar(context, state.message);
            EasyRLoaders.errorSnackBar(title: AppLocalizations.of(gt.Get.context!)!.error, message: AppLocalizations.of(gt.Get.context!)!.fetchDataError);
          } else if(state is AuthSuccess) {
            EasyRLoaders.successSnackBar(title: AppLocalizations.of(gt.Get.context!)!.success, message: AppLocalizations.of(gt.Get.context!)!.createSuccess);
            if(passChange == 'true') {
              gt.Get.toNamed(BaseRoutes.updatePasswd);
            } else {
              gt.Get.toNamed(BaseRoutes.appHome);
            }
          }
        },
        builder: (context, state) {
          if(state is AuthLoading) {
            return const Loader();
          }
          return Padding(
            padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
            child: Column(
              children: [
                Text(email.toLowerCase(), style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: EasyRSizes.spaceBtwSections),
                EasyRoundedContainer(
                  width: double.infinity,
                  child: Pinput(
                    length: 6,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    defaultPinTheme: defaultPinTheme,
                    focusedPinTheme: defaultPinTheme.copyWith(
                      decoration: defaultPinTheme.decoration!.copyWith(
                        border: Border.all(color: EasyRColors.info),
                        gradient: const LinearGradient(colors: [EasyRColors.info, EasyRColors.primary])
                      )
                    ),
                    onCompleted: (value) => context.read<AuthBloc>().add(
                      passChange == 'true'
                          ? AuthOTPVerifyForgotPassword(
                              email: email.trim().toLowerCase(),
                              otpCode: value,
                            )
                          : AuthOTPVerifySignup(
                              email: email.trim().toLowerCase(),
                              otpCode: value,
                            ),
                    ),                
                  ),
                ),
                const SizedBox(height: EasyRSizes.spaceBtwSections * 2),
                // GestureDetector(
                //   onTap: () {
                //     gt.Get.toNamed(BaseRoutes.login);
                //     //gt.Get.offAllNamed(BaseRoutes.verifyEmail, arguments: email.trim().toLowerCase());
                //     //EasyRLoaders.errorSnackBar(title: AppLocalizations.of(gt.Get.context!)!.success, message: AppLocalizations.of(gt.Get.context!)!.createSuccess);
                //   },
                //   child: RichText(
                //     text: TextSpan(
                //       text: "Did not receive the pin? ",
                //       style: Theme.of(context).textTheme.titleMedium,
                //       children: [
                //         TextSpan(
                //           text: "Resend",
                //           style: Theme.of(context).textTheme.titleMedium?.copyWith(
                //             fontWeight: FontWeight.bold,
                //             color: EasyRColors.primary
                //           ),
                //         )
                //       ]
                //     ),
                //   ),
                // )
              ],
            ),
          );
        },
      ),
    );
  }
}