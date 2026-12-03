import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:get_storage/get_storage.dart';
import 'package:local_auth/local_auth.dart';

const _kBiometricEnabled = 'biometricEnabled';

class BiometricService {
  final _auth = LocalAuthentication();
  final _storage = GetStorage();

  bool get isEnabled => _storage.read<bool>(_kBiometricEnabled) ?? false;

  Future<bool> canAuthenticate() async {
    if (kIsWeb) return false;
    final canCheck = await _auth.canCheckBiometrics;
    final isSupported = await _auth.isDeviceSupported();
    return canCheck && isSupported;
  }

  Future<bool> authenticate({String reason = 'Verify your identity to sign in to EasyRiz'}) {
    if (kIsWeb) return Future.value(false);
    return _auth.authenticate(
      localizedReason: reason,
      options: const AuthenticationOptions(biometricOnly: true),
    );
  }

  Future<void> setEnabled(bool value) async {
    await _storage.write(_kBiometricEnabled, value);
  }
}
