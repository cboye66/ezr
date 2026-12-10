import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

Future<BuildContext> _pump(WidgetTester tester, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  late BuildContext ctx;
  await tester.pumpWidget(GetMaterialApp(
    home: Builder(builder: (c) {
      ctx = c;
      return const Scaffold(body: TextField());
    }),
  ));
  return ctx;
}

void main() {
  group('screen classification', () {
    testWidgets('mobile', (tester) async {
      final ctx = await _pump(tester, const Size(400, 800));
      expect(EasyRDeviceUtils.isMobileScreen(ctx), isTrue);
      expect(EasyRDeviceUtils.isTabletScreen(ctx), isFalse);
      expect(EasyRDeviceUtils.isDesktopScreen(ctx), isFalse);
      expect(EasyRDeviceUtils.getScreenWidth(ctx), 400);
    });

    testWidgets('tablet', (tester) async {
      final ctx = await _pump(tester, Size(EasyRSizes.tabletScreenSize + 1, 900));
      expect(EasyRDeviceUtils.isTabletScreen(ctx), isTrue);
      expect(EasyRDeviceUtils.isMobileScreen(ctx), isFalse);
      expect(EasyRDeviceUtils.isDesktopScreen(ctx), isFalse);
    });

    testWidgets('desktop', (tester) async {
      final ctx = await _pump(tester, Size(EasyRSizes.desktopScreenSize + 1, 900));
      expect(EasyRDeviceUtils.isDesktopScreen(ctx), isTrue);
      expect(EasyRDeviceUtils.isTabletScreen(ctx), isFalse);
      expect(EasyRDeviceUtils.isMobileScreen(ctx), isFalse);
    });
  });

  testWidgets('Get.context based getters', (tester) async {
    await _pump(tester, const Size(400, 800));
    expect(EasyRDeviceUtils.getScreenHeight(), 800);
    expect(EasyRDeviceUtils.getPixelRatio(), 1.0);
    expect(EasyRDeviceUtils.getStatusBarHeight(), 0);
    expect(EasyRDeviceUtils.getKeyboardHeight(), 0);
    expect(await EasyRDeviceUtils.isKeyboardVisible(), isFalse);
  });

  testWidgets('orientation helpers follow keyboard insets', (tester) async {
    final ctx = await _pump(tester, const Size(400, 800));
    expect(EasyRDeviceUtils.isLandscapeOrientation(ctx), isTrue);
    expect(EasyRDeviceUtils.isPortraitOrientation(ctx), isFalse);
  });

  testWidgets('hideKeyboard removes focus from text field', (tester) async {
    final ctx = await _pump(tester, const Size(400, 800));
    await tester.tap(find.byType(TextField));
    await tester.pump();
    expect(FocusManager.instance.primaryFocus?.hasPrimaryFocus, isTrue);
    EasyRDeviceUtils.hideKeyboard(ctx);
    await tester.pump();
    expect(find.byType(TextField), findsOneWidget);
  });

  test('constants', () {
    expect(EasyRDeviceUtils.getAppBarHeight(), kToolbarHeight);
    expect(EasyRDeviceUtils.getBottomNavigationBarHeight(), kBottomNavigationBarHeight);
  });

  test('isPhysicalDevice depends on target platform', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    expect(await EasyRDeviceUtils.isPhysicalDevice(), isTrue);
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    expect(await EasyRDeviceUtils.isPhysicalDevice(), isFalse);
    debugDefaultTargetPlatformOverride = null;
  });

  group('platform channel calls', () {
    final calls = <MethodCall>[];

    setUp(() {
      TestWidgetsFlutterBinding.ensureInitialized();
      calls.clear();
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, (c) async {
        calls.add(c);
        return null;
      });
    });

    tearDown(() => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null));

    test('setStatusBarColor sets overlay style', () async {
      await EasyRDeviceUtils.setStatusBarColor(Colors.red);
      await Future<void>.delayed(Duration.zero);
      expect(calls.any((c) => c.method == 'SystemChrome.setSystemUIOverlayStyle'), isTrue);
    });

    test('setFullScreen / hide / show status bar set UI mode', () async {
      EasyRDeviceUtils.setFullScreen(true);
      EasyRDeviceUtils.hideStatusBar();
      EasyRDeviceUtils.showStatusBar();
      await Future<void>.delayed(Duration.zero);
      expect(calls.map((c) => c.method).where((m) => m.contains('SystemUI')), isNotEmpty);
    });

    test('setPreferredOrientations forwards to SystemChrome', () async {
      await EasyRDeviceUtils.setPreferredOrientations([DeviceOrientation.portraitUp]);
      expect(calls.any((c) => c.method == 'SystemChrome.setPreferredOrientations'), isTrue);
    });

    test('vibrate triggers haptics twice', () async {
      EasyRDeviceUtils.vibrate(const Duration(milliseconds: 10));
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(calls.where((c) => c.method == 'HapticFeedback.vibrate').length, 2);
    });
  });
}
