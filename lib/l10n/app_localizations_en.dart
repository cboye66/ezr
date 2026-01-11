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
        '0': 'No brands found.',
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
        '0': 'No categories found.',
        '1': 'Category',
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
  String nSettings(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        '0': 'No settings found',
        '1': 'Setting',
        'all': 'Business settings',
        'free': 'Free Shipping Threshold',
        'tax': 'Tax Rate',
        'shipping': 'Shipping Cost',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String nProfiles(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        '0': 'No profile found',
        '1': 'Profile',
        'uname': 'Username',
        'status': 'Status',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String get create => 'Create';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get save => 'Save';

  @override
  String get update => 'Update';

  @override
  String get featured => 'Featured';

  @override
  String get name => 'Name';

  @override
  String get bizname => 'Business Name';

  @override
  String get searchHere => 'Search here';

  @override
  String get error => 'Error';

  @override
  String get success => 'Success';

  @override
  String get fetchDataError => 'An error occurred while fetching data!';

  @override
  String get deleteItemError => 'An error occurred while deleting the item!';

  @override
  String get updateItemError => 'An error occurred while updating the item!';

  @override
  String get createItemError => 'An error occurred while creating the item!';

  @override
  String get deleteItem => 'Delete Item';

  @override
  String get deleteAsk => 'Are you sure you want to delete this item?';

  @override
  String get itemDeleted => 'Item deleted';

  @override
  String get deleteSuccess => 'The item was successfully deleted';

  @override
  String get updateSuccess => 'The item was successfully updated';

  @override
  String get createSuccess => 'The item was successfully created';
}
