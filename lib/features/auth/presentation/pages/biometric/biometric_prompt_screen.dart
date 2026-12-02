import 'package:easyriz/common/core/entities/user_entity.dart';
import 'package:easyriz/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/helpers/biometric_service.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';

class BiometricPromptScreen extends StatelessWidget {
  final UserEntity user;
  const BiometricPromptScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Iconsax.lock, size: 72, color: EasyRColors.primary),
                const SizedBox(height: 24),
                Text(
                  l.nFrontSettings('welcomeBack'),
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  l.nFrontSettings('biometricUnlockPrompt'),
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                ElevatedButton.icon(
                  onPressed: () => _authenticate(context),
                  icon: const Icon(Iconsax.finger_scan),
                  label: Text(l.nFrontSettings('biometricUnlock')),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 52),
                    backgroundColor: EasyRColors.primary,
                    foregroundColor: EasyRColors.white,
                  ),
                ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () => context.read<AuthBloc>().add(AuthSignOut()),
                  child: Text(l.nFrontSettings('signInWithPassword')),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _authenticate(BuildContext context) async {
    final l = AppLocalizations.of(context)!;
    try {
      final ok = await sl<BiometricService>().authenticate();
      if (ok && context.mounted) {
        context.read<AuthBloc>().add(AuthBiometricApproved(user));
      }
    } catch (e) {
      EasyRLoaders.errorSnackBar(
        title: 'Error',
        message: l.nFrontSettings('biometricFailed'),
      );
    }
  }
}
