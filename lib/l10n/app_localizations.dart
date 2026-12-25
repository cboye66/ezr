import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_af.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ha.dart';
import 'app_localizations_ig.dart';
import 'app_localizations_ln.dart';
import 'app_localizations_rw.dart';
import 'app_localizations_sn.dart';
import 'app_localizations_so.dart';
import 'app_localizations_sw.dart';
import 'app_localizations_xh.dart';
import 'app_localizations_yo.dart';
import 'app_localizations_zu.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('af'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('ha'),
    Locale('ig'),
    Locale('ln'),
    Locale('rw'),
    Locale('sn'),
    Locale('so'),
    Locale('sw'),
    Locale('xh'),
    Locale('yo'),
    Locale('zu')
  ];

  /// The conventional newborn programmer greeting
  ///
  /// In en, this message translates to:
  /// **'Hello World!'**
  String get helloWorld;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @code404.
  ///
  /// In en, this message translates to:
  /// **'Where do we go from here'**
  String get code404;

  /// No description provided for @code404b.
  ///
  /// In en, this message translates to:
  /// **'How did we move into an uncompleted building'**
  String get code404b;

  /// No description provided for @nSideBarItems.
  ///
  /// In en, this message translates to:
  /// **'{value, select, media{Media} categories{Categories} banners{Banners} products{Products} orders{Orders} brands{Marques} customers{Users} settings{Settings} profile{Profile} logout{Logout} other{{value}}}'**
  String nSideBarItems(String value);

  /// A translation for brands
  ///
  /// In en, this message translates to:
  /// **'{value, select, 0{No brands found.} 1{Brand} name{Brand Name} create{Create Brand} select1{Select brand} select2{Select brands} new{New Brand} update{Update Brand} other{{value}}}'**
  String nBrands(String value);

  /// A translation for banners
  ///
  /// In en, this message translates to:
  /// **'{value, select, 0{No banners found.} 1{Banner} name{Banner Name} title{Banner Title} create{Create Banner} select1{Select banner} select2{Select banners} new{New Banner} update{Update Banner} image{Banner Image} url{Target URL} active{Active} startDate{Start Date} endDate{End Date} other{{value}}}'**
  String nBanners(String value);

  /// A translation for categories
  ///
  /// In en, this message translates to:
  /// **'{value, select, 0{No categories found.} 1{Category} name{Category Name} create{Create Category} select1{Select category} select2{Select categories} new{New Category} update{Update Category} other{{value}}}'**
  String nCategories(String value);

  /// A translation for orders
  ///
  /// In en, this message translates to:
  /// **'{value, select, 0{No orders found.} 1{Order} number{Order Number} create{Create Order} select1{Select order} select2{Select orders} new{New Order} update{Update Order} orderStatus{Order Status} orderDate{Order Date} orderTotal{Order Total} customer{Customer} items{Items} pending{Pending} processing{Processing} shipped{Shipped} delivered{Delivered} cancelled{Cancelled} statusColumn{Status} ordersColumn{Orders} totalsColumn{Total} other{{value}}}'**
  String nOrders(String value);

  /// A translation for customers
  ///
  /// In en, this message translates to:
  /// **'{value, select, 0{No customers found.} 1{Customer} name{Customer Name} email{Email} phone{Phone} address{Address} create{Create Customer} select1{Select customer} select2{Select customers} new{New Customer} update{Update Customer} details{Customer Details} contact{Contact Details} shipping{Shipping Address} billing{Billing Address} other{{value}}}'**
  String nCustomers(String value);

  /// A translation for products
  ///
  /// In en, this message translates to:
  /// **'{value, select, 0{No products found.} 1{Product} name{Product Name} title{Product Title} description{Description} price{Price} salePrice{Sale Price} stock{Stock} sku{SKU} create{Create Product} select1{Select product} select2{Select products} new{New Product} update{Update Product} edit{Edit Product} image{Product Image} images{Product Images} thumbnail{Thumbnail} brand{Brand} category{Category} categories{Categories} variations{Variations} attributes{Attributes} creating{Creating Product} congratulations{Congratulations} goToProducts{Go to Products} removeVariations{Remove Variations} generateVariations{Generate Variations} generateVariationsMessage{Once the variations are created, you cannot add more attributes. In order to add more attributes, you have to delete any of the attributes.} generate{Generate} thumbnailImage{Thumbnail Image} additionalImages{Additional Images} sold{Sold} productDate{Date} actions{Actions} stockPricing{Stock & Pricing} allImages{All Product Images} basicInformation{Basic Information} productTitle{Product Title} productDescription{Product Description} addProductDescription{Add your Product Description here...} productThumbnail{Product Thumbnail} addThumbnail{Add Thumbnail} updateThumbnail{Update Thumbnail} productType{Product Type} single{Single} variable{Variable} selectCategories{Select Categories} productVariations{Product Variations} noVariations{There are no variations added for this product} visibility{Visibility} discard{Discard} saveChanges{Save Changes} selectBrand{Please select a brand for this product} selectThumbnail{Please add a thumbnail image for this product} variationDataError{Please check your variation data — some fields are invalid} variationRowError{Variation #n has invalid or missing data} productDataAndVariations{Product Data, Attributes and Variations} productCategories{Product Categories} uploadingProduct{Sit tight, your product is uploading…} updatingProduct{Sit tight, your product is being updated…} productCreated{Your product has been created!} productUpdated{Your product has been updated!} unsavedAttributeWarning{You have unsaved attribute text. Please tap Add or clear the field before submitting.} selectCategory{Please select at least one category for this product} other{{value}}}'**
  String nProducts(String value);

  /// A translation for media
  ///
  /// In en, this message translates to:
  /// **'{value, select, 0{No media found.} 1{Media} upload{Upload Media} selectMedia{Select Media} folder{Folder} file{File} image{Image} video{Video} document{Document} selectImages{Select Images} uploadImages{Upload Images} selectFolder{Select Folder} selectFolderMessage{Please select the folder to upload images} uploadConfirm{Are you sure you want to upload all the images?} uploading{Uploading Images} uploadingMessage{Hang on, your images are uploading...} deleteConfirm{Are you sure you want to delete this image?} uploadError{Something went wrong while uploading your images} dragDrop{Drag and Drop Images here} addImages{Add Images} loadError{Error getting images from database} deleteSuccess{Image successfully deleted from storage} deleteError{Deleting image failed} selectImageSource{Select Image Source} takePhoto{Take Photo} fromGallery{Choose from Gallery} mediaLibrary{Media Library} other{{value}}}'**
  String nMedia(String value);

  /// A translation for settings
  ///
  /// In en, this message translates to:
  /// **'{value, select, 0{No settings found} 1{Setting} all{Business settings} free{Free Shipping Threshold} tax{Tax Rate} shipping{Shipping Cost} shopActive{Shop Active} shopInactive{Shop Inactive} shopActiveDescription{When inactive, shop and products are hidden from customers.} other{{value}}}'**
  String nSettings(String value);

  /// A translation for profile
  ///
  /// In en, this message translates to:
  /// **'{value, select, 0{No profile found} 1{Profile} uname{Username} status{Status} other{{value}}}'**
  String nProfiles(String value);

  /// A translation for dashboard
  ///
  /// In en, this message translates to:
  /// **'{value, select, title{Dashboard} salesTotal{Sales Total} averageSales{Average Order Value} totalOrders{Total Orders} activeProducts{Active Products} visitors{Visitors} sinceLastMonth{Since last month} noData{--} other{{value}}}'**
  String nDashboard(String value);

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @featured.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get featured;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @bizname.
  ///
  /// In en, this message translates to:
  /// **'Business Name'**
  String get bizname;

  /// No description provided for @searchHere.
  ///
  /// In en, this message translates to:
  /// **'Search here'**
  String get searchHere;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// No description provided for @actions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get actions;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @role.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get role;

  /// No description provided for @registered.
  ///
  /// In en, this message translates to:
  /// **'Registered'**
  String get registered;

  /// No description provided for @fetchDataError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while fetching data!'**
  String get fetchDataError;

  /// No description provided for @deleteItemError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while deleting the item!'**
  String get deleteItemError;

  /// No description provided for @updateItemError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while updating the item!'**
  String get updateItemError;

  /// No description provided for @createItemError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while creating the item!'**
  String get createItemError;

  /// No description provided for @deleteItem.
  ///
  /// In en, this message translates to:
  /// **'Delete Item'**
  String get deleteItem;

  /// No description provided for @deleteAsk.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this item?'**
  String get deleteAsk;

  /// No description provided for @itemDeleted.
  ///
  /// In en, this message translates to:
  /// **'Item deleted'**
  String get itemDeleted;

  /// No description provided for @deleteSuccess.
  ///
  /// In en, this message translates to:
  /// **'The item was successfully deleted'**
  String get deleteSuccess;

  /// No description provided for @updateSuccess.
  ///
  /// In en, this message translates to:
  /// **'The item was successfully updated'**
  String get updateSuccess;

  /// No description provided for @createSuccess.
  ///
  /// In en, this message translates to:
  /// **'The item was successfully created'**
  String get createSuccess;

  /// A translation for frontshop/customer facing screens
  ///
  /// In en, this message translates to:
  /// **'{value, select, home{Home} store{Store} wishlist{Wishlist} profile{Profile} search{Search} cart{Cart} checkout{Checkout} checkoutAmount{CheckOut} orders{My Orders} productDetails{Product Details} reviews{Reviews} reviewsAndRatings{Review & Ratings} brands{Brands} shops{Shops} brandsAndShops{Brands and Shops} categories{Categories} popularCategories{Popular Categories} allProducts{All Products} featuredProducts{Featured Products} popularProducts{Popular Products} specialOffer{Special Offer} viewAll{View All} addToCart{Add to Cart} buyNow{Buy Now} placeOrder{Place Order} orderReview{Order Review} orderSuccess{Success! Your order has been placed} price{Price} stock{Stock} status{Status} inStock{In Stock} outOfStock{Out of Stock} description{Description} attributes{Attributes} variations{Variation} colors{Colors} size{Size} quantity{Quantity} subtotal{Subtotal} total{Total Price} shippingFee{Shipping Fee} taxFee{Tax Fee} paymentMethod{Payment Method} billingAddress{Billing Address} change{Change} close{Close} noDataFound{No data found!} youMightLike{You might like} featuredBrands{Featured Brands} apply{Apply} clear{Clear} filter{Filter} sortBy{Sort By} priceLowest{Price: Low to High} priceHighest{Price: High to Low} newest{Newest} popular{Popular} rating{Rating} ratingAndShare{Rating & Share} share{Share} writeReview{Write a Review} submitReview{Submit Review} rateYourPurchases{Rate your purchases} ratingsFromVerifiedPurchases{Ratings and reviews are from people who have purchased this product.} noReviewsYet{No reviews yet.} alreadyReviewed{You have already reviewed this product.} replyToReview{Reply to review} writeYourReply{Write your reply...} shopRating{Shop Rating} lowStock{Low stock} lowStockWarning{Only #n left in stock} showMore{Show more} showLess{Show less} readMore{Read more} other{{value}}}'**
  String nFrontshop(String value);

  /// A translation for the shopper profile screen
  ///
  /// In en, this message translates to:
  /// **'{value, select, title{Profile} accountDetails{Account Details} username{Username} email{Email} currency{Currency} language{Language} deleteAccount{Delete Account} editUsername{Edit Username} save{Save} usernameEmpty{Username cannot be empty} selectCurrency{Select Currency} selectLanguage{Select Language} english{English} french{Français} af{Afrikaans} sw{Kiswahili} es{Español} de{Deutsch} ha{Hausa} ig{Igbo} yo{Yorùbá} zu{isiZulu} xh{isiXhosa} sn{chiShona} so{Soomaali} rw{Kinyarwanda} ln{Lingála} lns{Lamnso\'} other{{value}}}'**
  String nFrontProfile(String value);

  /// A translation for the shopper settings/account screen
  ///
  /// In en, this message translates to:
  /// **'{value, select, account{Account} myEasyriz{My Easyriz} myAddresses{My Addresses} myAddressesSub{Set delivery address} myCart{My Cart} myCartSub{Manage items in cart} myOrders{My Orders} myOrdersSub{Track your order status and history} goToShop{Go to my shop} signIn{Sign In} signUp{Sign Up} logout{Logout} appVersion{App Version} build{Build} preferences{Preferences} biometricSignIn{Sign in with biometrics} biometricSignInSub{Use fingerprint or Face ID to unlock the app} biometricConfirmEnable{Confirm to enable biometric sign-in} biometricUnlock{Unlock with biometric} biometricUnlockPrompt{Use your biometric to unlock EasyRiz} biometricFailed{Biometric authentication failed} signInWithPassword{Sign in with password instead} welcomeBack{Welcome back} other{{value}}}'**
  String nFrontSettings(String value);

  /// Empty state message shown when no products match the user's preferred currency
  ///
  /// In en, this message translates to:
  /// **'No products available in {currency}. Change your currency in profile settings.'**
  String noCurrencyProducts(String currency);

  /// Context-specific empty state: no products for this category/brand/shop in the selected currency
  ///
  /// In en, this message translates to:
  /// **'No products in {context} in {currency}.'**
  String noCurrencyProductsIn(String context, String currency);

  /// Title for the language picker bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// Label for the language setting row in profile
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// Greeting subtitle in home screen app bar
  ///
  /// In en, this message translates to:
  /// **'Good day for shopping?'**
  String get homeAppbarTitle;

  /// Tagline headline in home screen app bar
  ///
  /// In en, this message translates to:
  /// **'Window shopping is harmless'**
  String get homeAppbarSubTitle;

  /// Placeholder text in home search bar
  ///
  /// In en, this message translates to:
  /// **'Search products ...'**
  String get searchProducts;

  /// Placeholder text in brands search bar
  ///
  /// In en, this message translates to:
  /// **'Search brands ...'**
  String get searchBrands;

  /// Section heading on shops listing screen
  ///
  /// In en, this message translates to:
  /// **'Check products by shop'**
  String get checkProductsByShop;

  /// Divider label between sign-in options on the login screen
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get orDivider;

  /// Google sign-in button label
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// Prompt text before the Sign Up link on login screen
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? '**
  String get noAccount;

  /// Link label to navigate to the app home/menu from the login screen
  ///
  /// In en, this message translates to:
  /// **'App Menu'**
  String get goToAppMenu;

  /// Prefix text before the App Menu link on the login screen
  ///
  /// In en, this message translates to:
  /// **'Go to '**
  String get goToAppMenuPrefix;

  /// Message of the web banner prompting mobile browser users to install the app
  ///
  /// In en, this message translates to:
  /// **'Get the EasyRiz app for a better experience'**
  String get installAppBannerMessage;

  /// Button label that opens the app store from the install banner
  ///
  /// In en, this message translates to:
  /// **'Get the app'**
  String get installAppBannerAction;

  /// Tooltip for the button that dismisses the install banner
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get installAppBannerDismiss;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['af', 'de', 'en', 'es', 'fr', 'ha', 'ig', 'ln', 'rw', 'sn', 'so', 'sw', 'xh', 'yo', 'zu'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'af': return AppLocalizationsAf();
    case 'de': return AppLocalizationsDe();
    case 'en': return AppLocalizationsEn();
    case 'es': return AppLocalizationsEs();
    case 'fr': return AppLocalizationsFr();
    case 'ha': return AppLocalizationsHa();
    case 'ig': return AppLocalizationsIg();
    case 'ln': return AppLocalizationsLn();
    case 'rw': return AppLocalizationsRw();
    case 'sn': return AppLocalizationsSn();
    case 'so': return AppLocalizationsSo();
    case 'sw': return AppLocalizationsSw();
    case 'xh': return AppLocalizationsXh();
    case 'yo': return AppLocalizationsYo();
    case 'zu': return AppLocalizationsZu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
