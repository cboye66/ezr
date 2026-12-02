
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/helpers/biometric_service.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart' as gt;
import 'package:get_storage/get_storage.dart';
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
  static const _kRememberMeKey = 'login_rememberMe';
  static const _kSavedEmailKey = 'login_savedEmail';

  // Email (PII) stored in platform secure storage (Keystore/Keychain).
  // Preference flag (bool, not PII) stays in GetStorage.
  final _secureStorage = const FlutterSecureStorage();
  final _prefStorage = GetStorage();
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool _rememberMe = false;
  bool _biometricAvailable = false;

  @override
  void initState() {
    super.initState();
    _rememberMe = _prefStorage.read<bool>(_kRememberMeKey) ?? false;
    if (_rememberMe) _loadSavedEmail();
    sl<BiometricService>().canAuthenticate().then((v) {
      if (mounted && v) setState(() => _biometricAvailable = true);
    });
  }

  Future<void> _loadSavedEmail() async {
    final saved = await _secureStorage.read(key: _kSavedEmailKey);
    if (saved != null && mounted) emailController.text = saved;
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _onLoginSuccess() {
    if (_rememberMe) {
      _prefStorage.write(_kRememberMeKey, true);
      _secureStorage.write(key: _kSavedEmailKey, value: emailController.text.trim().toLowerCase());
    } else {
      _prefStorage.remove(_kRememberMeKey);
      _secureStorage.delete(key: _kSavedEmailKey);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(0.0),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if(state is AuthFailure) {
            if(state.message == "Email not confirmed") {
              gt.Get.offAllNamed(BaseRoutes.verifyEmail, arguments:  emailController.text.trim().toLowerCase());
            } else {
              EasyRLoaders.errorSnackBar(title: AppLocalizations.of(context)!.error, message: AppLocalizations.of(gt.Get.context!)!.fetchDataError);
            }
          } else if(state is AuthSuccess) {
            _onLoginSuccess();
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
                          Checkbox(
                            value: _rememberMe,
                            onChanged: (value) => setState(() => _rememberMe = value ?? false),
                          ),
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
                                email: emailController.text.trim().toLowerCase(),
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
                      child: Text(AppLocalizations.of(context)!.orDivider, style: Theme.of(context).textTheme.bodySmall),
                    ),
                    const Expanded(child: Divider()),
                  ]),
                  const SizedBox(height: EasyRSizes.spaceBtwItems),
                  OutlinedButton.icon(
                    onPressed: () => context.read<AuthBloc>().add(AuthSignInWithGoogle()),
                    icon: Image.asset('assets/icons/google_logo.png', height: 22),
                    label: Text(AppLocalizations.of(context)!.continueWithGoogle),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                    ),
                  ),
                  if (_biometricAvailable) ...[
                    const SizedBox(height: EasyRSizes.spaceBtwItems),
                    OutlinedButton.icon(
                      onPressed: () => context.read<AuthBloc>().add(AuthBiometricSignIn()),
                      icon: const Icon(Iconsax.finger_scan),
                      label: Text(AppLocalizations.of(context)!.nFrontSettings('biometricSignIn')),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                      ),
                    ),
                  ],
                  const SizedBox(height:  EasyRSizes.spaceBtwSections * 2),
                  GestureDetector(
                    onTap: () {
                      gt.Get.toNamed(BaseRoutes.signUp);
                    },
                    child: RichText(
                      text: TextSpan(
                          text: AppLocalizations.of(context)!.noAccount,
                          style: Theme.of(context).textTheme.titleMedium,
                          children: [
                            TextSpan(
                              text: AppLocalizations.of(context)!.nFrontSettings('signUp'),
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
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
                          text: AppLocalizations.of(context)!.goToAppMenuPrefix,
                          style: Theme.of(context).textTheme.titleMedium,
                          children: [
                            TextSpan(
                              text: AppLocalizations.of(context)!.goToAppMenu,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: EasyRColors.primary,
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
