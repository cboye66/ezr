import 'package:easyriz/common/widgets/layouts/install_app_banner.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'pump_app.dart';

Widget _banner({bool isWeb = true, TargetPlatform? platform, List<Uri>? opened}) => SizedBox(
      height: 300,
      child: InstallAppBanner(
        isWeb: isWeb,
        platform: platform,
        onOpenStore: (u) async => opened?.add(u),
        child: const Text('content'),
      ),
    );

void main() {
  testWidgets('shows on Android web, opens Play Store and can be dismissed', (tester) async {
    final opened = <Uri>[];
    await pumpApp(tester, _banner(platform: TargetPlatform.android, opened: opened));
    final l10n = AppLocalizations.of(tester.element(find.text('content')))!;
    expect(find.text(l10n.installAppBannerMessage), findsOneWidget);

    await tester.tap(find.text(l10n.installAppBannerAction));
    expect(opened.single.toString(), kPlayStoreUrl);

    await tester.tap(find.byIcon(Icons.close));
    await tester.pump();
    expect(find.text(l10n.installAppBannerMessage), findsNothing);
    expect(find.text('content'), findsOneWidget);
  });

  testWidgets('hidden on desktop web, native apps and iOS without store URL', (tester) async {
    for (final w in [
      _banner(platform: TargetPlatform.macOS),
      _banner(isWeb: false, platform: TargetPlatform.android),
      _banner(platform: TargetPlatform.iOS),
    ]) {
      await pumpApp(tester, w);
      final l10n = AppLocalizations.of(tester.element(find.text('content')))!;
      expect(find.text(l10n.installAppBannerMessage), findsNothing);
    }
  });
}
