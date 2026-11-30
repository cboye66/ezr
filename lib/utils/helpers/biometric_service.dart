import 'package:get_storage/get_storage.dart';
import 'package:local_auth/local_auth.dart';

const _kBiometricEnabled = 'biometricEnabled';

class BiometricService {
  final _auth = LocalAuthentication();
  final _storage = GetStorage();

  bool get isEnabled => _storage.read<bool>(_kBiometricEnabled) ?? false;

  Future<bool> canAuthenticate() async {
    final canCheck = await _auth.canCheckBiometrics;
    final isSupported = await _auth.isDeviceSupported();
    return canCheck && isSupported;
  }

  Future<bool> authenticate({String reason = 'Verify your identity to sign in to EasyRiz'}) {
    return _auth.authenticate(
      localizedReason: reason,
      options: const AuthenticationOptions(biometricOnly: true),
    );
  }

  Future<void> setEnabled(bool value) async {
    await _storage.write(_kBiometricEnabled, value);
  }
}
