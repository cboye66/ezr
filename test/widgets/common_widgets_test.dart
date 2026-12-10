import 'package:easyriz/common/widgets/appbar/app_name.dart';
import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/appbar/tabbar.dart';
import 'package:easyriz/common/widgets/chips/rounded_choice_chips.dart';
import 'package:easyriz/common/widgets/containers/circular_container.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/containers/search_container.dart';
import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/common/widgets/layouts/grid_layout.dart';
import 'package:easyriz/common/widgets/list_tiles/settings_menu_tile.dart';
import 'package:easyriz/common/widgets/login_signup/form_divider.dart';
import 'package:easyriz/common/widgets/loaders/circular_loader.dart';
import 'package:easyriz/common/widgets/products/cart/add_remove_button.dart';
import 'package:easyriz/common/widgets/products/rating/rating_indicator.dart';
import 'package:easyriz/common/widgets/shimmers/list_tile_shimmer.dart';
import 'package:easyriz/common/widgets/shimmers/shimmer.dart';
import 'package:easyriz/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:easyriz/common/widgets/texts/area_section_heading.dart';
import 'package:easyriz/common/widgets/texts/brand_title_text.dart';
import 'package:easyriz/common/widgets/texts/page_heading.dart';
import 'package:easyriz/common/widgets/texts/product_price_text.dart';
import 'package:easyriz/common/widgets/texts/product_title_text.dart';
import 'package:easyriz/common/widgets/texts/section_heading.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'pump_app.dart';

void main() {
  group('texts', () {
    testWidgets('section / page / area headings render and react', (tester) async {
      var tapped = false;
      await pumpApp(
        tester,
        Column(children: [
          const EasyRSectionHeading(title: 'Section', rightSideWidget: Text('right')),
          const EasyRPageHeading(heading: 'Page'),
          EasyRAreaSectionHeading(title: 'Area', onPressed: () => tapped = true),
          const EasyRAreaSectionHeading(title: 'NoAction', showActionButton: false),
        ]),
      );
      expect(find.text('Section'), findsOneWidget);
      expect(find.text('right'), findsOneWidget);
      expect(find.text('Page'), findsOneWidget);
      expect(find.byType(TextButton), findsOneWidget);
      await tester.tap(find.byType(TextButton));
      expect(tapped, isTrue);
    });

    testWidgets('area heading uses custom button title', (tester) async {
      await pumpApp(tester, const EasyRAreaSectionHeading(title: 'A', buttonTitle: 'More'));
      expect(find.text('More'), findsOneWidget);
    });

    testWidgets('price text concatenates sign and price, supports line-through', (tester) async {
      await pumpApp(
        tester,
        const Column(children: [
          EasyRProductPriceText(currencySign: 'FCFA ', price: '5,000'),
          EasyRProductPriceText(price: '9', lineThrough: true, isLarge: true),
        ]),
      );
      expect(find.text('FCFA 5,000'), findsOneWidget);
      final struck = tester.widget<Text>(find.text('9'));
      expect(struck.style?.decoration, TextDecoration.lineThrough);
    });

    testWidgets('title and brand text truncate with ellipsis', (tester) async {
      await pumpApp(
        tester,
        const Column(children: [
          EasyRProductTitleText(title: 'Product', maxLines: 1, smallSize: true),
          EasyRBrandTitleText(title: 'Brand'),
        ]),
      );
      expect(tester.widget<Text>(find.text('Product')).overflow, TextOverflow.ellipsis);
      expect(tester.widget<Text>(find.text('Brand')).maxLines, 1);
    });
  });

  group('containers', () {
    testWidgets('rounded container shows border/shadow flags and handles tap', (tester) async {
      var taps = 0;
      await pumpApp(
        tester,
        EasyRoundedContainer(showBorder: true, onTap: () => taps++, child: const Text('inside')),
      );
      await tester.tap(find.text('inside'));
      expect(taps, 1);
      final box = tester.widget<Container>(find.byType(Container).first).decoration as BoxDecoration;
      expect(box.border, isNotNull);
      expect(box.boxShadow, isNotEmpty);
    });

    testWidgets('rounded container hides shadow when disabled', (tester) async {
      await pumpApp(tester, const EasyRoundedContainer(showShadow: false, child: Text('x')));
      final box = tester.widget<Container>(find.byType(Container).first).decoration as BoxDecoration;
      expect(box.boxShadow, isEmpty);
      expect(box.border, isNull);
    });

    testWidgets('circular container applies size', (tester) async {
      await pumpApp(tester, const EasyRCircularContainer(width: 40, height: 40, child: Text('c')));
      expect(tester.getSize(find.byType(EasyRCircularContainer)), const Size(40, 40));
    });

    testWidgets('search container: tap mode and form-field mode', (tester) async {
      var taps = 0;
      final changes = <String>[];
      await pumpApp(
        tester,
        Column(children: [
          EasyRSearchContainer(text: 'Search store', onTap: () => taps++),
          EasyRSearchContainer(text: 'Type here', useFormField: true, searchOnChanged: changes.add),
        ]),
      );
      await tester.tap(find.text('Search store'));
      expect(taps, 1);
      await tester.enterText(find.byType(TextFormField), 'shoes');
      expect(changes, ['shoes']);
    });
  });

  group('appbar / tabs', () {
    testWidgets('app bar shows title, actions and leading icon callback', (tester) async {
      var pressed = false;
      await pumpApp(
        tester,
        SizedBox(
          height: 80,
          child: Scaffold(
            appBar: EasyRAppBar(
              title: const Text('Title'),
              leadingIcon: Icons.menu,
              leadingOnPressed: () => pressed = true,
              actions: const [Icon(Icons.search)],
            ),
          ),
        ),
      );
      expect(find.text('Title'), findsOneWidget);
      expect(find.byIcon(Icons.search), findsOneWidget);
      await tester.tap(find.byIcon(Icons.menu));
      expect(pressed, isTrue);
    });

    testWidgets('app bar shows a back button only when requested', (tester) async {
      await pumpApp(
        tester,
        const SizedBox(height: 80, child: Scaffold(appBar: EasyRAppBar(showBackArrow: true))),
      );
      expect(find.byType(IconButton), findsOneWidget);
    });

    testWidgets('app name and tab bar', (tester) async {
      await pumpApp(
        tester,
        const SizedBox(
          height: 120,
          child: DefaultTabController(
            length: 2,
            child: Column(children: [
              AppName(),
              EasyRTabBar(tabs: [Tab(text: 'One'), Tab(text: 'Two')]),
            ]),
          ),
        ),
      );
      expect(find.text('EasyRiz'), findsOneWidget);
      expect(find.text('One'), findsOneWidget);
      await tester.tap(find.text('Two'));
      await tester.pump();
    });
  });

  group('interactive widgets', () {
    testWidgets('quantity buttons fire add / remove callbacks', (tester) async {
      var added = 0, removed = 0;
      await pumpApp(
        tester,
        EasyRProductQuantityWithRemoveButton(quantity: 3, add: () => added++, remove: () => removed++),
      );
      expect(find.text('3'), findsOneWidget);
      await tester.tap(find.byIcon(Icons.add));
      await tester.tap(find.byIcon(Icons.remove));
      expect([added, removed], [1, 1]);
    });

    testWidgets('choice chip renders text and reports selection', (tester) async {
      bool? value;
      await pumpApp(
        tester,
        EasyRChoiceChip(text: 'XL', selected: false, onSelected: (v) => value = v),
      );
      expect(find.text('XL'), findsOneWidget);
      await tester.tap(find.byType(ChoiceChip));
      expect(value, isTrue);
    });

    testWidgets('choice chip renders a swatch instead of text for colour names', (tester) async {
      await pumpApp(tester, const EasyRChoiceChip(text: 'Red', selected: true));
      expect(find.text('Red'), findsNothing);
      expect(find.byType(EasyRCircularContainer), findsOneWidget);
    });

    testWidgets('settings menu tile', (tester) async {
      var taps = 0;
      await pumpApp(
        tester,
        EasyRSettingsMenuTile(icon: Icons.person, title: 'Account', subTitle: 'Manage', onTap: () => taps++),
      );
      await tester.tap(find.text('Account'));
      expect(taps, 1);
      expect(find.text('Manage'), findsOneWidget);
    });

    testWidgets('form divider and rating indicator render', (tester) async {
      await pumpApp(
        tester,
        const Column(children: [
          EasyRFormDivider(dividerText: 'or'),
          EasyRatingBarIndicator(rating: 3.5),
        ]),
      );
      expect(find.text('or'), findsOneWidget);
      expect(find.byIcon(Icons.star), findsNothing);
    });
  });

  group('loaders and shimmers', () {
    testWidgets('circular loader shows a progress indicator', (tester) async {
      await pumpApp(tester, const EasyRCircularLoader());
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('shimmer effect and list tile shimmer build', (tester) async {
      await pumpApp(tester, const Column(children: [
        EasyRShimmerEffect(width: 20, height: 10),
        EasyRListTileShimmer(),
      ]));
      expect(find.byType(EasyRShimmerEffect), findsNWidgets(4));
    });

    testWidgets('product shimmer renders requested item count', (tester) async {
      await pumpApp(tester, const EasyRVerticalProductShimmer(itemCount: 2));
      expect(find.byType(EasyRShimmerEffect), findsNWidgets(6));
    });
  });

  group('layout', () {
    Future<void> pumpGrid(WidgetTester tester, double width, {int? columns}) => pumpApp(
          tester,
          EasyRGridLayout(
            itemCount: 8,
            mainAxisExtent: 20,
            crossAxisCount: columns,
            itemBuilder: (_, i) => Text('item $i'),
          ),
          size: Size(width, 900),
        );

    int columnsOf(WidgetTester tester) {
      final grid = tester.widget<GridView>(find.byType(GridView));
      return (grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount).crossAxisCount;
    }

    testWidgets('columns scale with width', (tester) async {
      await pumpGrid(tester, 400);
      expect(columnsOf(tester), 2);
      await pumpGrid(tester, EasyRSizes.tabletScreenSize + 10);
      expect(columnsOf(tester), 3);
      await pumpGrid(tester, EasyRSizes.desktopScreenSize + 10);
      expect(columnsOf(tester), 4);
    });

    testWidgets('explicit crossAxisCount wins', (tester) async {
      await pumpGrid(tester, 400, columns: 1);
      expect(columnsOf(tester), 1);
    });

    testWidgets('ResponsiveDesign picks mobile / tablet / desktop', (tester) async {
      const widget = ResponsiveDesign(desktop: Text('desktop'), tablet: Text('tablet'), mobile: Text('mobile'));
      await pumpApp(tester, const SizedBox(height: 50, child: widget), size: const Size(400, 900));
      expect(find.text('mobile'), findsOneWidget);
      await pumpApp(tester, const SizedBox(height: 50, child: widget), size: Size(EasyRSizes.tabletScreenSize + 1, 900));
      expect(find.text('tablet'), findsOneWidget);
      await pumpApp(tester, const SizedBox(height: 50, child: widget), size: Size(EasyRSizes.desktopScreenSize + 1, 900));
      expect(find.text('desktop'), findsOneWidget);
    });
  });
}
