import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../l10n/app_localizations.dart';

/// LocalizationsDelegate that loads Lamnso' (Nso') strings from
/// assets/l10n/lns.json and vends them as an [AppLocalizations] subclass.
///
/// Register in GetMaterialApp:
///   localizationsDelegates: [
///     LnsLocalizationsDelegate.delegate,
///     ...AppLocalizations.localizationsDelegates,
///   ],
///   supportedLocales: [
///     const Locale('lns'),
///     ...AppLocalizations.supportedLocales,
///   ],
class LnsLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const LnsLocalizationsDelegate._();

  static const LnsLocalizationsDelegate delegate = LnsLocalizationsDelegate._();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'lns';

  @override
  Future<AppLocalizations> load(Locale locale) async {
    final raw = await rootBundle.loadString('assets/l10n/lns.json');
    final Map<String, dynamic> data = json.decode(raw) as Map<String, dynamic>;
    return _LnsLocalizations(data);
  }

  @override
  bool shouldReload(LnsLocalizationsDelegate old) => false;
}

/// [AppLocalizations] implementation backed by the lns.json asset map.
/// Falls back to English for any key not present in the JSON.
class _LnsLocalizations extends AppLocalizations {
  _LnsLocalizations(this._data) : super('lns');

  final Map<String, dynamic> _data;

  // ── helpers ───────────────────────────────────────────────────────────────

  /// Look up a flat string key (e.g. "create", "helloWorld").
  String _str(String key, String fallback) {
    final v = _data[key];
    return (v is String) ? v : fallback;
  }

  /// Look up a key inside a nested select-block map (e.g. nFrontshop → home).
  /// Falls back to [selectorFallback] when the selector is missing, or to
  /// [groupFallback] when the whole group is missing.
  String _sel(String group, String selector, String selectorFallback,
      {String groupFallback = ''}) {
    final g = _data[group];
    if (g is! Map) return groupFallback.isNotEmpty ? groupFallback : selectorFallback;
    final v = g[selector];
    return (v is String) ? v : selectorFallback;
  }

  // ── flat strings ──────────────────────────────────────────────────────────

  @override
  String get helloWorld => _str('helloWorld', 'Hello World!');

  @override
  String get amount => _str('amount', 'Amount');

  @override
  String get code404 => _str('code404', 'Where do we go from here');

  @override
  String get code404b => _str('code404b', 'How did we move into an uncompleted building');

  @override
  String get create => _str('create', 'Create');

  @override
  String get cancel => _str('cancel', 'Cancel');

  @override
  String get confirm => _str('confirm', 'Confirm');

  @override
  String get save => _str('save', 'Save');

  @override
  String get update => _str('update', 'Update');

  @override
  String get featured => _str('featured', 'Featured');

  @override
  String get name => _str('name', 'Name');

  @override
  String get bizname => _str('bizname', 'Business Name');

  @override
  String get searchHere => _str('searchHere', 'Search here');

  @override
  String get error => _str('error', 'Error');

  @override
  String get success => _str('success', 'Success');

  @override
  String get actions => _str('actions', 'Actions');

  @override
  String get date => _str('date', 'Date');

  @override
  String get role => _str('role', 'Role');

  @override
  String get registered => _str('registered', 'Registered');

  @override
  String get fetchDataError => _str('fetchDataError', 'An error occurred while fetching data!');

  @override
  String get deleteItemError => _str('deleteItemError', 'An error occurred while deleting the item!');

  @override
  String get updateItemError => _str('updateItemError', 'An error occurred while updating the item!');

  @override
  String get createItemError => _str('createItemError', 'An error occurred while creating the item!');

  @override
  String get deleteItem => _str('deleteItem', 'Delete Item');

  @override
  String get deleteAsk => _str('deleteAsk', 'Are you sure you want to delete this item?');

  @override
  String get itemDeleted => _str('itemDeleted', 'Item deleted');

  @override
  String get deleteSuccess => _str('deleteSuccess', 'The item was successfully deleted');

  @override
  String get updateSuccess => _str('updateSuccess', 'The item was successfully updated');

  @override
  String get createSuccess => _str('createSuccess', 'The item was successfully created');

  @override
  String get selectLanguage => _str('selectLanguage', 'Select Language');

  @override
  String get language => _str('language', 'Language');

  @override
  String get homeAppbarTitle => _str('homeAppbarTitle', 'Good day for shopping?');

  @override
  String get homeAppbarSubTitle => _str('homeAppbarSubTitle', 'Window shopping is harmless');

  @override
  String get searchProducts => _str('searchProducts', 'Search products ...');

  @override
  String get searchBrands => _str('searchBrands', 'Search brands ...');

  @override
  String get checkProductsByShop => _str('checkProductsByShop', 'Check products by shop');

  @override
  String get orDivider => _str('orDivider', 'or');

  @override
  String get continueWithGoogle => _str('continueWithGoogle', 'Continue with Google');

  @override
  String get noAccount => _str('noAccount', "Don't have an account? ");

  @override
  String get goToAppMenu => _str('goToAppMenu', 'App Menu');

  @override
  String get goToAppMenuPrefix => _str('goToAppMenuPrefix', 'Go to ');

  // ── parameterised strings ─────────────────────────────────────────────────

  @override
  String noCurrencyProducts(String currency) {
    final tpl = _str('noCurrencyProducts',
        'No products available in {currency}. Change your currency in profile settings.');
    return tpl.replaceAll('{currency}', currency);
  }

  @override
  String noCurrencyProductsIn(String context, String currency) {
    final tpl = _str('noCurrencyProductsIn', 'No products in {context} in {currency}.');
    return tpl.replaceAll('{context}', context).replaceAll('{currency}', currency);
  }

  // ── select-block methods ──────────────────────────────────────────────────

  @override
  String nSideBarItems(String value) =>
      _sel('nSideBarItems', value, value);

  @override
  String nBrands(String value) =>
      _sel('nBrands', value, value);

  @override
  String nBanners(String value) =>
      _sel('nBanners', value, value);

  @override
  String nCategories(String value) =>
      _sel('nCategories', value, value);

  @override
  String nOrders(String value) =>
      _sel('nOrders', value, value);

  @override
  String nCustomers(String value) =>
      _sel('nCustomers', value, value);

  @override
  String nProducts(String value) =>
      _sel('nProducts', value, value);

  @override
  String nMedia(String value) =>
      _sel('nMedia', value, value);

  @override
  String nSettings(String value) =>
      _sel('nSettings', value, value);

  @override
  String nProfiles(String value) =>
      _sel('nProfiles', value, value);

  @override
  String nDashboard(String value) =>
      _sel('nDashboard', value, value);

  @override
  String nFrontshop(String value) =>
      _sel('nFrontshop', value, value);

  @override
  String nFrontProfile(String value) =>
      _sel('nFrontProfile', value, value);

  @override
  String nFrontSettings(String value) =>
      _sel('nFrontSettings', value, value);
}
