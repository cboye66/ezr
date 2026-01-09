// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get helloWorld => 'Hello World!';

  @override
  String get amount => 'Amount';

  @override
  String get code404 => 'Where do we go from here';

  @override
  String get code404b => 'How did we move into an uncompleted building';

  @override
  String nSideBarItems(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'media': 'Media',
        'categories': 'Categories',
        'banners': 'Banners',
        'products': 'Products',
        'orders': 'Orders',
        'brands': 'Marques',
        'customers': 'Customers',
        'settings': 'Settings',
        'profile': 'Profile',
        'logout': 'Logout',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String nBrands(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        '0': 'No brands',
        '1': 'Brand',
        'name': 'Brand Name',
        'create': 'Create Brand',
        'select1': 'Select brand',
        'select2': 'Select brands',
        'new': 'New Brand',
        'update': 'Update Brand',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String nCategories(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        '0': 'No categories',
        '1': 'Categories',
        'name': 'Category Name',
        'create': 'Create Category',
        'select1': 'Select category',
        'select2': 'Select categories',
        'new': 'New Category',
        'update': 'Update Category',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String get create => 'Create';

  @override
  String get save => 'Save';

  @override
  String get update => 'Update';

  @override
  String get featured => 'Featured';

  @override
  String get name => 'Name';

  @override
  String get searchHere => 'Search here';
}
