// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hausa (`ha`).
class AppLocalizationsHa extends AppLocalizations {
  AppLocalizationsHa([String locale = 'ha']) : super(locale);

  @override
  String get helloWorld => 'Sannu Duniya!';

  @override
  String get amount => 'Adadin Kudi';

  @override
  String get code404 => 'Ina za mu je daga nan';

  @override
  String get code404b => 'Yaya muka shiga gini marar kammala';

  @override
  String nSideBarItems(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'media': 'Kafofin watsa labarai',
        'categories': 'Rukunoni',
        'banners': 'Allunan Talla',
        'products': 'Kayayyaki',
        'orders': 'Umarni',
        'brands': 'Alamu',
        'customers': 'Masu amfani',
        'settings': 'Saitunan',
        'profile': 'Bayani na sirri',
        'logout': 'Fita',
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
        '0': 'Ba a samu alamu ba.',
        '1': 'Alama',
        'name': 'Sunan Alama',
        'create': 'Ƙirƙiri Alama',
        'select1': 'Zaɓi alama',
        'select2': 'Zaɓi alamu',
        'new': 'Sabuwar Alama',
        'update': 'Sabunta Alama',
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
        '0': 'Ba a samu allunan talla ba.',
        '1': 'Alluna na Talla',
        'name': 'Sunan Alluna na Talla',
        'title': 'Taken Alluna na Talla',
        'create': 'Ƙirƙiri Alluna na Talla',
        'select1': 'Zaɓi alluna na talla',
        'select2': 'Zaɓi allunan talla',
        'new': 'Sabuwar Alluna na Talla',
        'update': 'Sabunta Alluna na Talla',
        'image': 'Hoton Alluna na Talla',
        'url': 'URL ɗin Manufa',
        'active': 'Aiki',
        'startDate': 'Ranar Farawa',
        'endDate': 'Ranar Ƙarewa',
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
        '0': 'Ba a samu rukunoni ba.',
        '1': 'Rukuni',
        'name': 'Sunan Rukuni',
        'create': 'Ƙirƙiri Rukuni',
        'select1': 'Zaɓi rukuni',
        'select2': 'Zaɓi rukunoni',
        'new': 'Sabon Rukuni',
        'update': 'Sabunta Rukuni',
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
        '0': 'Ba a samu umarni ba.',
        '1': 'Umurni',
        'number': 'Lambar Umurni',
        'create': 'Ƙirƙiri Umurni',
        'select1': 'Zaɓi umurni',
        'select2': 'Zaɓi umarni',
        'new': 'Sabon Umurni',
        'update': 'Sabunta Umurni',
        'orderStatus': 'Matsayin Umurni',
        'orderDate': 'Ranar Umurni',
        'orderTotal': 'Jimlar Umurni',
        'customer': 'Abokin ciniki',
        'items': 'Kayayyaki',
        'pending': 'Ana jira',
        'processing': 'Ana sarrafa',
        'shipped': 'An aika',
        'delivered': 'An kai',
        'cancelled': 'An soke',
        'statusColumn': 'Matsayi',
        'ordersColumn': 'Umarni',
        'totalsColumn': 'Jimla',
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
        '0': 'Ba a samu abokan ciniki ba.',
        '1': 'Abokin ciniki',
        'name': 'Sunan Abokin ciniki',
        'email': 'Imel',
        'phone': 'Wayar tarho',
        'address': 'Adireshi',
        'create': 'Ƙirƙiri Abokin ciniki',
        'select1': 'Zaɓi abokin ciniki',
        'select2': 'Zaɓi abokan ciniki',
        'new': 'Sabon Abokin ciniki',
        'update': 'Sabunta Abokin ciniki',
        'details': 'Bayanan Abokin ciniki',
        'contact': 'Bayanan Tuntuɓa',
        'shipping': 'Adreshin Jigilar kaya',
        'billing': 'Adreshin Biyan kuɗi',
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
        '0': 'Ba a samu kayayyaki ba.',
        '1': 'Kaya',
        'name': 'Sunan Kaya',
        'title': 'Taken Kaya',
        'description': 'Bayanai',
        'price': 'Farashi',
        'salePrice': 'Farashin Tallace-tallace',
        'stock': 'Ajiya',
        'sku': 'SKU',
        'create': 'Ƙirƙiri Kaya',
        'select1': 'Zaɓi kaya',
        'select2': 'Zaɓi kayayyaki',
        'new': 'Sabon Kaya',
        'update': 'Sabunta Kaya',
        'edit': 'Gyara Kaya',
        'image': 'Hoton Kaya',
        'images': 'Hotuna na Kaya',
        'thumbnail': 'Thumbnail',
        'brand': 'Alama',
        'category': 'Rukuni',
        'categories': 'Rukunoni',
        'variations': 'Bambance-bambance',
        'attributes': 'Halaye',
        'creating': 'Ana ƙirƙirar Kaya',
        'congratulations': 'Taya murna',
        'goToProducts': 'Je zuwa Kayayyaki',
        'removeVariations': 'Cire Bambance-bambance',
        'generateVariations': 'Samar da Bambance-bambance',
        'generateVariationsMessage': 'Da zarar an ƙirƙiri bambance-bambance, ba za ku iya ƙara ƙarin halaye ba. Don ƙara ƙarin halaye, dole ne ku share wani daga cikin halaye.',
        'generate': 'Samar',
        'thumbnailImage': 'Hoton Thumbnail',
        'additionalImages': 'Ƙarin Hotuna',
        'sold': 'An sayar',
        'productDate': 'Kwanan wata',
        'actions': 'Ayyuka',
        'stockPricing': 'Ajiya & Farashi',
        'allImages': 'Dukkan Hotuna na Kaya',
        'basicInformation': 'Bayanan Asali',
        'productTitle': 'Taken Kaya',
        'productDescription': 'Bayanin Kaya',
        'addProductDescription': 'Ƙara bayanin kayan naka a nan...',
        'productThumbnail': 'Thumbnail na Kaya',
        'addThumbnail': 'Ƙara Thumbnail',
        'updateThumbnail': 'Sabunta Thumbnail',
        'productType': 'Nau\'in Kaya',
        'single': 'Ɗaya',
        'variable': 'Mai bambanci',
        'selectCategories': 'Zaɓi Rukunoni',
        'productVariations': 'Bambance-bambancen Kaya',
        'noVariations': 'Babu bambance-bambance da aka ƙara wa wannan kayan',
        'visibility': 'Bayyanawa',
        'discard': 'Watsar da shi',
        'saveChanges': 'Ajiye Canje-canje',
        'selectBrand': 'Da fatan za a zaɓi alama don wannan kayan',
        'selectThumbnail': 'Da fatan za a ƙara hoton thumbnail don wannan kayan',
        'variationDataError': 'Da fatan za a duba bayanan bambanci — wasu filayen ba su dace ba',
        'variationRowError': 'Bambanci #n yana da bayanan da ba su dace ba ko kuma ba su cika ba',
        'productDataAndVariations': 'Bayanan Kaya, Halaye da Bambance-bambance',
        'productCategories': 'Rukunonin Kaya',
        'uploadingProduct': 'Jira kaɗan, ana loda kayan naka…',
        'updatingProduct': 'Jira kaɗan, ana sabunta kayan naka…',
        'productCreated': 'An ƙirƙiri kayan naka!',
        'productUpdated': 'An sabunta kayan naka!',
        'unsavedAttributeWarning': 'Kuna da rubutun hali da ba a adana ba. Da fatan za a danna Ƙara ko share filin kafin a ƙaddamar.',
        'selectCategory': 'Da fatan za a zaɓi aƙalla rukuni ɗaya don wannan kayan',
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
        '0': 'Ba a samu kafofin watsa labarai ba.',
        '1': 'Kafofin watsa labarai',
        'upload': 'Loda Kafofin watsa labarai',
        'selectMedia': 'Zaɓi Kafofin watsa labarai',
        'folder': 'Fayil ɗin',
        'file': 'Fayil',
        'image': 'Hoto',
        'video': 'Bidiyo',
        'document': 'Takarda',
        'selectImages': 'Zaɓi Hotuna',
        'uploadImages': 'Loda Hotuna',
        'selectFolder': 'Zaɓi Fayil ɗin',
        'selectFolderMessage': 'Da fatan za a zaɓi fayil ɗin don loda hotuna',
        'uploadConfirm': 'Shin kuna tabbata kuna son loda dukkan hotuna?',
        'uploading': 'Ana loda Hotuna',
        'uploadingMessage': 'Jira kaɗan, ana loda hotunanku...',
        'deleteConfirm': 'Shin kuna tabbata kuna son share wannan hoto?',
        'uploadError': 'Wani abu ya yi kuskure yayin loda hotunanku',
        'dragDrop': 'Ja da sako Hotuna a nan',
        'addImages': 'Ƙara Hotuna',
        'loadError': 'Kuskure wajen samun hotuna daga bayanan bayanai',
        'deleteSuccess': 'An share hoto daga ajiya cikin nasara',
        'deleteError': 'Sharewa na hoto ya kasa',
        'selectImageSource': 'Zaɓi Tushen Hoto',
        'takePhoto': 'Ɗauki Hoto',
        'fromGallery': 'Zaɓi daga Gallery',
        'mediaLibrary': 'Dakin Ajiya na Kafofin watsa labarai',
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
        '0': 'Ba a samu saitunan ba',
        '1': 'Saituna',
        'all': 'Saitunan Kasuwanci',
        'free': 'Iyakar Jigilar kaya kyauta',
        'tax': 'Ƙimar Haraji',
        'shipping': 'Kuɗin Jigilar kaya',
        'shopActive': 'Shago Yana aiki',
        'shopInactive': 'Shago Ba ya aiki',
        'shopActiveDescription': 'Lokacin da ba ya aiki, an ɓoye shago da kayayyaki daga abokan ciniki.',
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
        '0': 'Ba a samu bayani na sirri ba',
        '1': 'Bayani na sirri',
        'uname': 'Sunan mai amfani',
        'status': 'Matsayi',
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
        'salesTotal': 'Jimlar Tallace-tallace',
        'averageSales': 'Matsakaicin Darajar Umurni',
        'totalOrders': 'Jimlar Umarni',
        'activeProducts': 'Kayayyaki masu aiki',
        'visitors': 'Baƙi',
        'sinceLastMonth': 'Tun watan da ya wuce',
        'noData': '--',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String get create => 'Ƙirƙira';

  @override
  String get cancel => 'Soke';

  @override
  String get confirm => 'Tabbatar';

  @override
  String get save => 'Ajiye';

  @override
  String get update => 'Sabunta';

  @override
  String get featured => 'Shahararru';

  @override
  String get name => 'Suna';

  @override
  String get bizname => 'Sunan Kasuwanci';

  @override
  String get searchHere => 'Nema a nan';

  @override
  String get error => 'Kuskure';

  @override
  String get success => 'Nasara';

  @override
  String get actions => 'Ayyuka';

  @override
  String get date => 'Kwanan wata';

  @override
  String get role => 'Rawa';

  @override
  String get registered => 'An yi rajista';

  @override
  String get fetchDataError => 'Kuskure ya faru yayin neman bayanan!';

  @override
  String get deleteItemError => 'Kuskure ya faru yayin share abin!';

  @override
  String get updateItemError => 'Kuskure ya faru yayin sabunta abin!';

  @override
  String get createItemError => 'Kuskure ya faru yayin ƙirƙirar abin!';

  @override
  String get deleteItem => 'Share Abu';

  @override
  String get deleteAsk => 'Shin kuna tabbata kuna son share wannan abu?';

  @override
  String get itemDeleted => 'An share abu';

  @override
  String get deleteSuccess => 'An share abin cikin nasara';

  @override
  String get updateSuccess => 'An sabunta abin cikin nasara';

  @override
  String get createSuccess => 'An ƙirƙiri abin cikin nasara';

  @override
  String nFrontshop(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'home': 'Gida',
        'store': 'Shago',
        'wishlist': 'Jerin Sha\'awa',
        'profile': 'Bayani na sirri',
        'search': 'Nema',
        'cart': 'Kwandon siye',
        'checkout': 'Biya',
        'checkoutAmount': 'Biyan kuɗi',
        'orders': 'Umarni na',
        'productDetails': 'Bayanan Kaya',
        'reviews': 'Kulewa',
        'reviewsAndRatings': 'Kulewa & Kimantawa',
        'brands': 'Alamu',
        'shops': 'Shaguna',
        'brandsAndShops': 'Alamu da Shaguna',
        'categories': 'Rukunoni',
        'popularCategories': 'Shahararrun Rukunoni',
        'allProducts': 'Dukkan Kayayyaki',
        'featuredProducts': 'Shahararrun Kayayyaki',
        'popularProducts': 'Shahararrun Kayayyaki',
        'specialOffer': 'Tayin Musamman',
        'viewAll': 'Duba Duka',
        'addToCart': 'Ƙara zuwa Kwandon siye',
        'buyNow': 'Saya Yanzu',
        'placeOrder': 'Yi Umurni',
        'orderReview': 'Duba Umurni',
        'orderSuccess': 'Nasara! An ɗauki umurnin ku',
        'price': 'Farashi',
        'stock': 'Ajiya',
        'status': 'Matsayi',
        'inStock': 'Yana cikin ajiya',
        'outOfStock': 'Ba ya cikin ajiya',
        'description': 'Bayanai',
        'attributes': 'Halaye',
        'variations': 'Bambanci',
        'colors': 'Launuka',
        'size': 'Girma',
        'quantity': 'Yawa',
        'subtotal': 'Jimillar farashi',
        'total': 'Jimlar Farashi',
        'shippingFee': 'Kuɗin Jigilar kaya',
        'taxFee': 'Kuɗin Haraji',
        'paymentMethod': 'Hanyar Biyan kuɗi',
        'billingAddress': 'Adreshin Biyan kuɗi',
        'change': 'Canza',
        'close': 'Rufe',
        'noDataFound': 'Ba a samu bayanai ba!',
        'youMightLike': 'Kuna iya son wannan',
        'featuredBrands': 'Shahararrun Alamu',
        'apply': 'Yi amfani',
        'clear': 'Share',
        'filter': 'Tace',
        'sortBy': 'Tsara ta',
        'priceLowest': 'Farashi: Daga ƙasa zuwa sama',
        'priceHighest': 'Farashi: Daga sama zuwa ƙasa',
        'newest': 'Sabon',
        'popular': 'Shahararru',
        'rating': 'Kimantawa',
        'ratingAndShare': 'Kimantawa & Raba',
        'share': 'Raba',
        'writeReview': 'Rubuta Kulewa',
        'submitReview': 'Ƙaddamar da Kulewa',
        'rateYourPurchases': 'Kimanta siyan ku',
        'ratingsFromVerifiedPurchases': 'Kimantawa da kulewa daga mutanen da suka saya wannan kaya.',
        'noReviewsYet': 'Babu kulewa tukuna.',
        'alreadyReviewed': 'Kun riga kun yi kulewa ga wannan kayan.',
        'replyToReview': 'Amsa kulewa',
        'writeYourReply': 'Rubuta amsarku...',
        'shopRating': 'Kimantawar Shago',
        'lowStock': 'Ajiya kaɗan',
        'lowStockWarning': 'Kashi #n ne kawai ya rage a ajiya',
        'showMore': 'Nuna ƙari',
        'showLess': 'Nuna ƙasa',
        'readMore': 'Karanta ƙari',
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
        'title': 'Bayani na sirri',
        'accountDetails': 'Bayanan Asusun',
        'username': 'Sunan mai amfani',
        'email': 'Imel',
        'currency': 'Kuɗi',
        'language': 'Harshe',
        'deleteAccount': 'Share Asusun',
        'editUsername': 'Gyara Sunan mai amfani',
        'save': 'Ajiye',
        'usernameEmpty': 'Sunan mai amfani ba zai iya zama komai ba',
        'selectCurrency': 'Zaɓi Kuɗi',
        'selectLanguage': 'Zaɓi Harshe',
        'english': 'English',
        'french': 'Français',
        'ha': 'Hausa',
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
        'account': 'Asusun',
        'myEasyriz': 'Easyriz na',
        'myAddresses': 'Adireshi na',
        'myAddressesSub': 'Saita adreshin isar da kaya',
        'myCart': 'Kwandon siye na',
        'myCartSub': 'Sarrafa kayayyaki a cikin kwandon siye',
        'myOrders': 'Umarni na',
        'myOrdersSub': 'Bi diddigin matsayin umurni da tarihi',
        'goToShop': 'Je zuwa shago na',
        'signIn': 'Shiga',
        'signUp': 'Yi rajista',
        'logout': 'Fita',
        'appVersion': 'Sigar App',
        'build': 'Gini',
        'preferences': 'Zaɓuɓɓuka',
        'biometricSignIn': 'Shiga da alamomin jiki',
        'biometricSignInSub': 'Yi amfani da yatsa ko Face ID don buɗe app',
        'biometricConfirmEnable': 'Tabbatar da kunna shigan ta alamomin jiki',
        'biometricUnlock': 'Buɗe da alamomin jiki',
        'biometricUnlockPrompt': 'Yi amfani da alamomin jiki don buɗe EasyRiz',
        'biometricFailed': 'Tantancewar alamomin jiki ta kasa',
        'signInWithPassword': 'Yi amfani da kalmar sirri',
        'welcomeBack': 'Maraba da dawowa',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String noCurrencyProducts(String currency) {
    return 'Babu kayayyaki da ake samu a cikin $currency. Canza kuɗin ku a saitunan bayani na sirri.';
  }

  @override
  String noCurrencyProductsIn(String context, String currency) {
    return 'Babu kayayyaki a cikin $context a $currency.';
  }

  @override
  String get selectLanguage => 'Zaɓi Harshe';

  @override
  String get language => 'Harshe';

  @override
  String get homeAppbarTitle => 'Yau rana ce mai kyau don siye?';

  @override
  String get homeAppbarSubTitle => 'Duba shago ba zai cutar ba';

  @override
  String get searchProducts => 'Nemi kayayyaki ...';

  @override
  String get searchBrands => 'Nemi alamu ...';

  @override
  String get checkProductsByShop => 'Duba kayayyaki ta shago';

  @override
  String get orDivider => 'ko';

  @override
  String get continueWithGoogle => 'Ci gaba da Google';

  @override
  String get noAccount => 'Ba ku da asusun? ';

  @override
  String get goToAppMenu => 'Menu na App';

  @override
  String get goToAppMenuPrefix => 'Je zuwa ';

  @override
  String get installAppBannerMessage => 'Get the EasyRiz app for a better experience';

  @override
  String get installAppBannerAction => 'Get the app';

  @override
  String get installAppBannerDismiss => 'Dismiss';
}
