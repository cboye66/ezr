import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:connectivity_plus_platform_interface/connectivity_plus_platform_interface.dart';
import 'package:easyriz/utils/helpers/network_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class _FakeConnectivity extends ConnectivityPlatform with MockPlatformInterfaceMixin {
  List<ConnectivityResult> current = [ConnectivityResult.wifi];
  bool throwPlatform = false;
  final controller = StreamController<List<ConnectivityResult>>.broadcast();

  @override
  Future<List<ConnectivityResult>> checkConnectivity() async {
    if (throwPlatform) throw PlatformException(code: 'x');
    return current;
  }

  @override
  Stream<List<ConnectivityResult>> get onConnectivityChanged => controller.stream;
}

void main() {
  late _FakeConnectivity fake;

  setUp(() {
    fake = _FakeConnectivity();
    ConnectivityPlatform.instance = fake;
  });

  test('isConnected is true for wifi/mobile', () async {
    final manager = NetworkManager();
    expect(await manager.isConnected(), isTrue);
    fake.current = [ConnectivityResult.mobile];
    expect(await manager.isConnected(), isTrue);
  });

  test('isConnected is false for none or platform errors', () async {
    final manager = NetworkManager();
    fake.current = [ConnectivityResult.none];
    expect(await manager.isConnected(), isFalse);
    fake.throwPlatform = true;
    expect(await manager.isConnected(), isFalse);
  });

  testWidgets('shows toast when connectivity drops, none when online', (tester) async {
    await tester.pumpWidget(GetMaterialApp(
      home: const Scaffold(body: SizedBox()),
    ));
    final manager = NetworkManager()..onInit();

    fake.controller.add([ConnectivityResult.wifi]);
    await tester.pump();
    expect(find.text('No Internet Connection'), findsNothing);

    fake.controller.add([ConnectivityResult.none]);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('No Internet Connection'), findsOneWidget);

    manager.onClose();
    await tester.pumpAndSettle(const Duration(seconds: 4));
  });
}
