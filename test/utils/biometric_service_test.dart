import 'dart:io';

import 'package:easyriz/utils/helpers/biometric_service.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_storage/get_storage.dart';
import 'package:local_auth/local_auth.dart';
import 'package:local_auth_platform_interface/local_auth_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class _FakeLocalAuth extends LocalAuthPlatform with MockPlatformInterfaceMixin {
  bool biometrics = true;
  bool supported = true;
  bool result = true;
  String? lastReason;
  bool? lastBiometricOnly;

  @override
  Future<bool> deviceSupportsBiometrics() async => biometrics;

  @override
  Future<bool> isDeviceSupported() async => supported;

  @override
  Future<bool> authenticate({
    required String localizedReason,
    required Iterable<AuthMessages> authMessages,
    AuthenticationOptions options = const AuthenticationOptions(),
  }) async {
    lastReason = localizedReason;
    lastBiometricOnly = options.biometricOnly;
    return result;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _FakeLocalAuth fake;
  late Directory tmp;

  setUpAll(() async {
    tmp = Directory.systemTemp.createTempSync('biometric_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (call) async => tmp.path,
    );
    await GetStorage.init();
  });

  tearDownAll(() => tmp.deleteSync(recursive: true));

  setUp(() async {
    fake = _FakeLocalAuth();
    LocalAuthPlatform.instance = fake;
    await GetStorage().erase();
  });

  test('isEnabled defaults to false and follows setEnabled', () async {
    final service = BiometricService();
    expect(service.isEnabled, isFalse);
    await service.setEnabled(true);
    expect(service.isEnabled, isTrue);
    await service.setEnabled(false);
    expect(service.isEnabled, isFalse);
  });

  test('canAuthenticate requires biometrics and device support', () async {
    final service = BiometricService();
    expect(await service.canAuthenticate(), isTrue);
    fake.biometrics = false;
    expect(await service.canAuthenticate(), isFalse);
    fake.biometrics = true;
    fake.supported = false;
    expect(await service.canAuthenticate(), isFalse);
  });

  test('authenticate passes reason and requires biometrics only', () async {
    final service = BiometricService();
    expect(await service.authenticate(reason: 'because'), isTrue);
    expect(fake.lastReason, 'because');
    expect(fake.lastBiometricOnly, isTrue);

    fake.result = false;
    expect(await service.authenticate(), isFalse);
    expect(fake.lastReason, contains('EasyRiz'));
  });
}
