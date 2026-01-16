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
  String nBanners(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        '0': 'No banners found.',
        '1': 'Banner',
        'name': 'Banner Name',
        'title': 'Banner Title',
        'create': 'Create Banner',
        'select1': 'Select banner',
        'select2': 'Select banners',
        'new': 'New Banner',
        'update': 'Update Banner',
        'image': 'Banner Image',
        'url': 'Target URL',
        'active': 'Active',
        'startDate': 'Start Date',
        'endDate': 'End Date',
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
  String nOrders(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        '0': 'No orders found.',
        '1': 'Order',
        'number': 'Order Number',
        'create': 'Create Order',
        'select1': 'Select order',
        'select2': 'Select orders',
        'new': 'New Order',
        'update': 'Update Order',
        'orderStatus': 'Order Status',
        'orderDate': 'Order Date',
        'orderTotal': 'Order Total',
        'customer': 'Customer',
        'items': 'Items',
        'pending': 'Pending',
        'processing': 'Processing',
        'shipped': 'Shipped',
        'delivered': 'Delivered',
        'cancelled': 'Cancelled',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String nCustomers(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        '0': 'No customers found.',
        '1': 'Customer',
        'name': 'Customer Name',
        'email': 'Email',
        'phone': 'Phone',
        'address': 'Address',
        'create': 'Create Customer',
        'select1': 'Select customer',
        'select2': 'Select customers',
        'new': 'New Customer',
        'update': 'Update Customer',
        'details': 'Customer Details',
        'contact': 'Contact Details',
        'shipping': 'Shipping Address',
        'billing': 'Billing Address',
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
