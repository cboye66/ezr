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
        'customers': 'Users',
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
        'statusColumn': 'Status',
        'ordersColumn': 'Orders',
        'totalsColumn': 'Total',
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
  String nProducts(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        '0': 'No products found.',
        '1': 'Product',
        'name': 'Product Name',
        'title': 'Product Title',
        'description': 'Description',
        'price': 'Price',
        'salePrice': 'Sale Price',
        'stock': 'Stock',
        'sku': 'SKU',
        'create': 'Create Product',
        'select1': 'Select product',
        'select2': 'Select products',
        'new': 'New Product',
        'update': 'Update Product',
        'edit': 'Edit Product',
        'image': 'Product Image',
        'images': 'Product Images',
        'thumbnail': 'Thumbnail',
        'brand': 'Brand',
        'category': 'Category',
        'categories': 'Categories',
        'variations': 'Variations',
        'attributes': 'Attributes',
        'creating': 'Creating Product',
        'congratulations': 'Congratulations',
        'goToProducts': 'Go to Products',
        'removeVariations': 'Remove Variations',
        'generateVariations': 'Generate Variations',
        'generateVariationsMessage': 'Once the variations are created, you cannot add more attributes. In order to add more attributes, you have to delete any of the attributes.',
        'generate': 'Generate',
        'thumbnailImage': 'Thumbnail Image',
        'additionalImages': 'Additional Images',
        'sold': 'Sold',
        'productDate': 'Date',
        'actions': 'Actions',
        'stockPricing': 'Stock & Pricing',
        'allImages': 'All Product Images',
        'basicInformation': 'Basic Information',
        'productTitle': 'Product Title',
        'productDescription': 'Product Description',
        'addProductDescription': 'Add your Product Description here...',
        'productThumbnail': 'Product Thumbnail',
        'addThumbnail': 'Add Thumbnail',
        'updateThumbnail': 'Update Thumbnail',
        'productType': 'Product Type',
        'single': 'Single',
        'variable': 'Variable',
        'selectCategories': 'Select Categories',
        'productVariations': 'Product Variations',
        'noVariations': 'There are no variations added for this product',
        'visibility': 'Visibility',
        'discard': 'Discard',
        'saveChanges': 'Save Changes',
        'selectBrand': 'Please select a brand for this product',
        'selectThumbnail': 'Please add a thumbnail image for this product',
        'variationDataError': 'Please check your variation data — some fields are invalid',
        'variationRowError': 'Variation #n has invalid or missing data',
        'productDataAndVariations': 'Product Data, Attributes and Variations',
        'productCategories': 'Product Categories',
        'uploadingProduct': 'Sit tight, your product is uploading…',
        'updatingProduct': 'Sit tight, your product is being updated…',
        'productCreated': 'Your product has been created!',
        'productUpdated': 'Your product has been updated!',
        'unsavedAttributeWarning': 'You have unsaved attribute text. Please tap Add or clear the field before submitting.',
        'selectCategory': 'Please select at least one category for this product',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String nMedia(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        '0': 'No media found.',
        '1': 'Media',
        'upload': 'Upload Media',
        'selectMedia': 'Select Media',
        'folder': 'Folder',
        'file': 'File',
        'image': 'Image',
        'video': 'Video',
        'document': 'Document',
        'selectImages': 'Select Images',
        'uploadImages': 'Upload Images',
        'selectFolder': 'Select Folder',
        'selectFolderMessage': 'Please select the folder to upload images',
        'uploadConfirm': 'Are you sure you want to upload all the images?',
        'uploading': 'Uploading Images',
        'uploadingMessage': 'Hang on, your images are uploading...',
        'deleteConfirm': 'Are you sure you want to delete this image?',
        'uploadError': 'Something went wrong while uploading your images',
        'dragDrop': 'Drag and Drop Images here',
        'addImages': 'Add Images',
        'loadError': 'Error getting images from database',
        'deleteSuccess': 'Image successfully deleted from storage',
        'deleteError': 'Deleting image failed',
        'selectImageSource': 'Select Image Source',
        'takePhoto': 'Take Photo',
        'fromGallery': 'Choose from Gallery',
        'mediaLibrary': 'Media Library',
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
        'shopActive': 'Shop Active',
        'shopInactive': 'Shop Inactive',
        'shopActiveDescription': 'When inactive, shop and products are hidden from customers.',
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
  String nDashboard(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'title': 'Dashboard',
        'salesTotal': 'Sales Total',
        'averageSales': 'Average Order Value',
        'totalOrders': 'Total Orders',
        'activeProducts': 'Active Products',
        'visitors': 'Visitors',
        'sinceLastMonth': 'Since last month',
        'noData': '--',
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
  String get actions => 'Actions';

  @override
  String get date => 'Date';

  @override
  String get role => 'Role';

  @override
  String get registered => 'Registered';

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

  @override
  String nFrontshop(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'home': 'Home',
        'store': 'Store',
        'wishlist': 'Wishlist',
        'profile': 'Profile',
        'search': 'Search',
        'cart': 'Cart',
        'checkout': 'Checkout',
        'checkoutAmount': 'CheckOut',
        'orders': 'My Orders',
        'productDetails': 'Product Details',
        'reviews': 'Reviews',
        'reviewsAndRatings': 'Review & Ratings',
        'brands': 'Brands',
        'shops': 'Shops',
        'brandsAndShops': 'Brands and Shops',
        'categories': 'Categories',
        'popularCategories': 'Popular Categories',
        'allProducts': 'All Products',
        'featuredProducts': 'Featured Products',
        'popularProducts': 'Popular Products',
        'specialOffer': 'Special Offer',
        'viewAll': 'View All',
        'addToCart': 'Add to Cart',
        'buyNow': 'Buy Now',
        'placeOrder': 'Place Order',
        'orderReview': 'Order Review',
        'orderSuccess': 'Success! Your order has been placed',
        'price': 'Price',
        'stock': 'Stock',
        'status': 'Status',
        'inStock': 'In Stock',
        'outOfStock': 'Out of Stock',
        'description': 'Description',
        'attributes': 'Attributes',
        'variations': 'Variation',
        'colors': 'Colors',
        'size': 'Size',
        'quantity': 'Quantity',
        'subtotal': 'Subtotal',
        'total': 'Total Price',
        'shippingFee': 'Shipping Fee',
        'taxFee': 'Tax Fee',
        'paymentMethod': 'Payment Method',
        'billingAddress': 'Billing Address',
        'change': 'Change',
        'close': 'Close',
        'noDataFound': 'No data found!',
        'youMightLike': 'You might like',
        'featuredBrands': 'Featured Brands',
        'apply': 'Apply',
        'clear': 'Clear',
        'filter': 'Filter',
        'sortBy': 'Sort By',
        'priceLowest': 'Price: Low to High',
        'priceHighest': 'Price: High to Low',
        'newest': 'Newest',
        'popular': 'Popular',
        'rating': 'Rating',
        'ratingAndShare': 'Rating & Share',
        'share': 'Share',
        'writeReview': 'Write a Review',
        'submitReview': 'Submit Review',
        'rateYourPurchases': 'Rate your purchases',
        'ratingsFromVerifiedPurchases': 'Ratings and reviews are from people who have purchased this product.',
        'noReviewsYet': 'No reviews yet.',
        'alreadyReviewed': 'You have already reviewed this product.',
        'replyToReview': 'Reply to review',
        'writeYourReply': 'Write your reply...',
        'shopRating': 'Shop Rating',
        'lowStock': 'Low stock',
        'lowStockWarning': 'Only #n left in stock',
        'showMore': 'Show more',
        'showLess': 'Show less',
        'readMore': 'Read more',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String nFrontProfile(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'title': 'Profile',
        'accountDetails': 'Account Details',
        'username': 'Username',
        'email': 'Email',
        'currency': 'Currency',
        'language': 'Language',
        'deleteAccount': 'Delete Account',
        'editUsername': 'Edit Username',
        'save': 'Save',
        'usernameEmpty': 'Username cannot be empty',
        'selectCurrency': 'Select Currency',
        'selectLanguage': 'Select Language',
        'english': 'English',
        'french': 'Français',
        'af': 'Afrikaans',
        'sw': 'Kiswahili',
        'es': 'Español',
        'de': 'Deutsch',
        'ha': 'Hausa',
        'ig': 'Igbo',
        'yo': 'Yorùbá',
        'zu': 'isiZulu',
        'xh': 'isiXhosa',
        'sn': 'chiShona',
        'so': 'Soomaali',
        'rw': 'Kinyarwanda',
        'ln': 'Lingála',
        'lns': 'Lamnso\'',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String nFrontSettings(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'account': 'Account',
        'myEasyriz': 'My Easyriz',
        'myAddresses': 'My Addresses',
        'myAddressesSub': 'Set delivery address',
        'myCart': 'My Cart',
        'myCartSub': 'Manage items in cart',
        'myOrders': 'My Orders',
        'myOrdersSub': 'Track your order status and history',
        'goToShop': 'Go to my shop',
        'signIn': 'Sign In',
        'signUp': 'Sign Up',
        'logout': 'Logout',
        'appVersion': 'App Version',
        'build': 'Build',
        'preferences': 'Preferences',
        'biometricSignIn': 'Sign in with biometrics',
        'biometricSignInSub': 'Use fingerprint or Face ID to unlock the app',
        'biometricConfirmEnable': 'Confirm to enable biometric sign-in',
        'biometricUnlock': 'Unlock with biometric',
        'biometricUnlockPrompt': 'Use your biometric to unlock EasyRiz',
        'biometricFailed': 'Biometric authentication failed',
        'signInWithPassword': 'Sign in with password instead',
        'welcomeBack': 'Welcome back',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String noCurrencyProducts(String currency) {
    return 'No products available in $currency. Change your currency in profile settings.';
  }

  @override
  String noCurrencyProductsIn(String context, String currency) {
    return 'No products in $context in $currency.';
  }

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get language => 'Language';

  @override
  String get homeAppbarTitle => 'Good day for shopping?';

  @override
  String get homeAppbarSubTitle => 'Window shopping is harmless';

  @override
  String get searchProducts => 'Search products ...';

  @override
  String get searchBrands => 'Search brands ...';

  @override
  String get checkProductsByShop => 'Check products by shop';

  @override
  String get orDivider => 'or';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get noAccount => 'Don\'t have an account? ';

  @override
  String get goToAppMenu => 'App Menu';

  @override
  String get goToAppMenuPrefix => 'Go to ';

  @override
  String get installAppBannerMessage => 'Get the EasyRiz app for a better experience';

  @override
  String get installAppBannerAction => 'Get the app';

  @override
  String get installAppBannerDismiss => 'Dismiss';
}
