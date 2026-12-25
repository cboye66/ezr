// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Igbo (`ig`).
class AppLocalizationsIg extends AppLocalizations {
  AppLocalizationsIg([String locale = 'ig']) : super(locale);

  @override
  String get helloWorld => 'Nnọọ n\'ụwa!';

  @override
  String get amount => 'Ọnụ ego';

  @override
  String get code404 => 'Ebe ka anyị ga-aga site ebe a';

  @override
  String get code404b => 'Kedu ka anyị si banye n\'ụlọ a na-adịghị emechi';

  @override
  String nSideBarItems(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'media': 'Mgbasa ozi',
        'categories': 'Ụdị',
        'banners': 'Akara',
        'products': 'Ngwongwo',
        'orders': 'Iwu',
        'brands': 'Akara ngosi',
        'customers': 'Ndị ọrụ',
        'settings': 'Ntọala',
        'profile': 'Profaịlụ',
        'logout': 'Pụọ',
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
        '0': 'Ahụghị akara ngosi ọ bụla.',
        '1': 'Akara ngosi',
        'name': 'Aha akara ngosi',
        'create': 'Mepụta akara ngosi',
        'select1': 'Họọrọ akara ngosi',
        'select2': 'Họọrọ akara ngosi',
        'new': 'Akara ngosi ọhụrụ',
        'update': 'Melite akara ngosi',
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
        '0': 'Ahụghị akara ọ bụla.',
        '1': 'Akara',
        'name': 'Aha akara',
        'title': 'Isi okwu akara',
        'create': 'Mepụta akara',
        'select1': 'Họọrọ akara',
        'select2': 'Họọrọ akara',
        'new': 'Akara ọhụrụ',
        'update': 'Melite akara',
        'image': 'Onyonyo akara',
        'url': 'URL nọọ',
        'active': 'Na-arụ ọrụ',
        'startDate': 'Ụbọchị mmalite',
        'endDate': 'Ụbọchị njedebe',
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
        '0': 'Ahụghị ụdị ọ bụla.',
        '1': 'Ụdị',
        'name': 'Aha ụdị',
        'create': 'Mepụta ụdị',
        'select1': 'Họọrọ ụdị',
        'select2': 'Họọrọ ụdị',
        'new': 'Ụdị ọhụrụ',
        'update': 'Melite ụdị',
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
        '0': 'Ahụghị iwu ọ bụla.',
        '1': 'Iwu',
        'number': 'Nọmba iwu',
        'create': 'Mepụta iwu',
        'select1': 'Họọrọ iwu',
        'select2': 'Họọrọ iwu',
        'new': 'Iwu ọhụrụ',
        'update': 'Melite iwu',
        'orderStatus': 'Ọnọdụ iwu',
        'orderDate': 'Ụbọchị iwu',
        'orderTotal': 'Ngụkọta iwu',
        'customer': 'Onye ahịa',
        'items': 'Ihe ndị ọ bụla',
        'pending': 'Na-atọ ụtọ',
        'processing': 'Na-arụ ọrụ',
        'shipped': 'Ezigara',
        'delivered': 'Eweretara',
        'cancelled': 'Kagbuo',
        'statusColumn': 'Ọnọdụ',
        'ordersColumn': 'Iwu',
        'totalsColumn': 'Ngụkọta',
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
        '0': 'Ahụghị onye ahịa ọ bụla.',
        '1': 'Onye ahịa',
        'name': 'Aha onye ahịa',
        'email': 'Ozi-email',
        'phone': 'Ekwe',
        'address': 'Adreesị',
        'create': 'Mepụta onye ahịa',
        'select1': 'Họọrọ onye ahịa',
        'select2': 'Họọrọ ndị ahịa',
        'new': 'Onye ahịa ọhụrụ',
        'update': 'Melite onye ahịa',
        'details': 'Nkọwa onye ahịa',
        'contact': 'Nkọwa kọntakti',
        'shipping': 'Adreesị ihekata',
        'billing': 'Adreesị ụgwọ',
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
        '0': 'Ahụghị ngwongwo ọ bụla.',
        '1': 'Ngwongwo',
        'name': 'Aha ngwongwo',
        'title': 'Isi okwu ngwongwo',
        'description': 'Nkọwa',
        'price': 'Ọnụ ahịa',
        'salePrice': 'Ọnụ ahịa ire',
        'stock': 'Stock',
        'sku': 'SKU',
        'create': 'Mepụta ngwongwo',
        'select1': 'Họọrọ ngwongwo',
        'select2': 'Họọrọ ngwongwo',
        'new': 'Ngwongwo ọhụrụ',
        'update': 'Melite ngwongwo',
        'edit': 'Dezie ngwongwo',
        'image': 'Onyonyo ngwongwo',
        'images': 'Onyonyo ngwongwo',
        'thumbnail': 'Thumbnail',
        'brand': 'Akara ngosi',
        'category': 'Ụdị',
        'categories': 'Ụdị',
        'variations': 'Ụdịdị',
        'attributes': 'Àgwà',
        'creating': 'Na-emepụta ngwongwo',
        'congratulations': 'Ọ dị mma!',
        'goToProducts': 'Gaa ngwongwo',
        'removeVariations': 'Hichapụ ụdịdị',
        'generateVariations': 'Mepụta ụdịdị',
        'generateVariationsMessage': 'Ọ bụrụ na ụdịdị ejiri mepụta, ị gaghị enwe ike ịgbakwunye àgwà ọzọ. Iji gbakwunye àgwà ọzọ, ị ga-ehichapụ ụdịdị àgwà ọ bụla.',
        'generate': 'Mepụta',
        'thumbnailImage': 'Onyonyo thumbnail',
        'additionalImages': 'Onyonyo ndị ọzọ',
        'sold': 'Ire',
        'productDate': 'Ụbọchị',
        'actions': 'Mmemme',
        'stockPricing': 'Stock & Ọnụ ahịa',
        'allImages': 'Onyonyo ngwongwo niile',
        'basicInformation': 'Ozi bụ isi',
        'productTitle': 'Isi okwu ngwongwo',
        'productDescription': 'Nkọwa ngwongwo',
        'addProductDescription': 'Tinye nkọwa ngwongwo gị ebe a...',
        'productThumbnail': 'Thumbnail ngwongwo',
        'addThumbnail': 'Tinye thumbnail',
        'updateThumbnail': 'Melite thumbnail',
        'productType': 'Ụdị ngwongwo',
        'single': 'Otu',
        'variable': 'Dị iche iche',
        'selectCategories': 'Họọrọ ụdị',
        'productVariations': 'Ụdịdị ngwongwo',
        'noVariations': 'Enweghị ụdịdị etinye maka ngwongwo a',
        'visibility': 'Ọhịa',
        'discard': 'Ahapụ',
        'saveChanges': 'Chekwa mgbanwe',
        'selectBrand': 'Biko họọrọ akara ngosi maka ngwongwo a',
        'selectThumbnail': 'Biko tinye onyonyo thumbnail maka ngwongwo a',
        'variationDataError': 'Biko lelee data ụdịdị gị — ụfọdụ mpaghara adịghị mma',
        'variationRowError': 'Ụdịdị #n nwere data adịghị mma ma ọ bụ na-enweghị data',
        'productDataAndVariations': 'Data ngwongwo, Àgwà na Ụdịdị',
        'productCategories': 'Ụdị ngwongwo',
        'uploadingProduct': 'Nọrọ ebe a, e ji na-ebugo ngwongwo gị…',
        'updatingProduct': 'Nọrọ ebe a, a na-emelitezie ngwongwo gị…',
        'productCreated': 'Emepụtara ngwongwo gị!',
        'productUpdated': 'Emelitere ngwongwo gị!',
        'unsavedAttributeWarning': 'Ị nwere ederede àgwà a chekwaghị. Biko pịa Tinye ma ọ bụ hichapụ ubi tupu ị nyefee.',
        'selectCategory': 'Biko họọrọ ụdị otu ma ọ bụ karịa maka ngwongwo a',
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
        '0': 'Ahụghị mgbasa ozi ọ bụla.',
        '1': 'Mgbasa ozi',
        'upload': 'Bulite mgbasa ozi',
        'selectMedia': 'Họọrọ mgbasa ozi',
        'folder': 'Folda',
        'file': 'Faịlụ',
        'image': 'Onyonyo',
        'video': 'Vidiyo',
        'document': 'Akwụkwọ',
        'selectImages': 'Họọrọ onyonyo',
        'uploadImages': 'Bulite onyonyo',
        'selectFolder': 'Họọrọ folda',
        'selectFolderMessage': 'Biko họọrọ folda iji bulite onyonyo',
        'uploadConfirm': 'Ị n\'eche na-ebulite onyonyo niile?',
        'uploading': 'Na-ebugo onyonyo',
        'uploadingMessage': 'Chere, a na-ebugo onyonyo gị...',
        'deleteConfirm': 'Ị n\'eche na-ehichapụ onyonyo a?',
        'uploadError': 'Ihe mere mgbe a na-ebugo onyonyo gị',
        'dragDrop': 'Dọkpụrụ ma ọ bụ dobe onyonyo ebe a',
        'addImages': 'Tinye onyonyo',
        'loadError': 'Njehie n\'enweta onyonyo site na ntanetị',
        'deleteSuccess': 'Ehichapụrụ onyonyo site na nchekwa',
        'deleteError': 'Ọ dajọrọ n\'ehichapụ onyonyo',
        'selectImageSource': 'Họọrọ ebe onyonyo',
        'takePhoto': 'Chụpụ foto',
        'fromGallery': 'Họọrọ site na galọri',
        'mediaLibrary': 'Nchekwa mgbasa ozi',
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
        '0': 'Ahụghị ntọala ọ bụla',
        '1': 'Ntọala',
        'all': 'Ntọala azụmahịa',
        'free': 'Ọ dị mma maka ihekata n\'efu',
        'tax': 'Ọnụego ụtụ isi',
        'shipping': 'Ọnụ ego ihekata',
        'shopActive': 'Ahịa na-arụ ọrụ',
        'shopInactive': 'Ahịa anaghị arụ ọrụ',
        'shopActiveDescription': 'Mgbe anaghị arụ ọrụ, a na-ezochi ahịa na ngwongwo n\'anya ndị ahịa.',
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
        '0': 'Ahụghị profaịlụ ọ bụla',
        '1': 'Profaịlụ',
        'uname': 'Aha ndị ọrụ',
        'status': 'Ọnọdụ',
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
        'title': 'Dassboodu',
        'salesTotal': 'Ngụkọta ire',
        'averageSales': 'Ọnụ iwu n\'etiti',
        'totalOrders': 'Ngụkọta iwu',
        'activeProducts': 'Ngwongwo na-arụ ọrụ',
        'visitors': 'Ndị ọbịa',
        'sinceLastMonth': 'Kemgbe ọnwa gara aga',
        'noData': '--',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String get create => 'Mepụta';

  @override
  String get cancel => 'Kagbuo';

  @override
  String get confirm => 'Kwenye';

  @override
  String get save => 'Chekwa';

  @override
  String get update => 'Melite';

  @override
  String get featured => 'A họpụtara';

  @override
  String get name => 'Aha';

  @override
  String get bizname => 'Aha azụmahịa';

  @override
  String get searchHere => 'Chọọ ebe a';

  @override
  String get error => 'Njehie';

  @override
  String get success => 'Ọ dị mma';

  @override
  String get actions => 'Mmemme';

  @override
  String get date => 'Ụbọchị';

  @override
  String get role => 'Ọrụ';

  @override
  String get registered => 'Dedenye';

  @override
  String get fetchDataError => 'Njehie mere mgbe a na-enweta data!';

  @override
  String get deleteItemError => 'Njehie mere mgbe a na-ehichapụ ihe a!';

  @override
  String get updateItemError => 'Njehie mere mgbe a na-emelite ihe a!';

  @override
  String get createItemError => 'Njehie mere mgbe a na-emepụta ihe a!';

  @override
  String get deleteItem => 'Hichapụ ihe';

  @override
  String get deleteAsk => 'Ị n\'eche na-ehichapụ ihe a?';

  @override
  String get itemDeleted => 'Ehichapụrụ ihe';

  @override
  String get deleteSuccess => 'Ehichapụrụ ihe n\'ụzọ ọma';

  @override
  String get updateSuccess => 'Emelitere ihe n\'ụzọ ọma';

  @override
  String get createSuccess => 'Emepụtara ihe n\'ụzọ ọma';

  @override
  String nFrontshop(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'home': 'Ụlọ',
        'store': 'Ahịa',
        'wishlist': 'Ndepụta ihe achọrọ',
        'profile': 'Profaịlụ',
        'search': 'Chọọ',
        'cart': 'Baskit',
        'checkout': 'Kwụọ ụgwọ',
        'checkoutAmount': 'Kwụọ ụgwọ',
        'orders': 'Iwu m',
        'productDetails': 'Nkọwa ngwongwo',
        'reviews': 'Nyocha',
        'reviewsAndRatings': 'Nyocha & Ntinye ọnụ',
        'brands': 'Akara ngosi',
        'shops': 'Ahịa',
        'brandsAndShops': 'Akara ngosi na ahịa',
        'categories': 'Ụdị',
        'popularCategories': 'Ụdị ndị a ma ama',
        'allProducts': 'Ngwongwo niile',
        'featuredProducts': 'Ngwongwo a họpụtara',
        'popularProducts': 'Ngwongwo ndị a ma ama',
        'specialOffer': 'Ntụle pụrụ iche',
        'viewAll': 'Hụ niile',
        'addToCart': 'Tinye n\'ọkpọ',
        'buyNow': 'Zụta ugbu a',
        'placeOrder': 'Tinye iwu',
        'orderReview': 'Nyocha iwu',
        'orderSuccess': 'Ọ dị mma! Etinyela iwu gị',
        'price': 'Ọnụ ahịa',
        'stock': 'Stock',
        'status': 'Ọnọdụ',
        'inStock': 'Dị n\'ọchịchọ',
        'outOfStock': 'Apịtaala',
        'description': 'Nkọwa',
        'attributes': 'Àgwà',
        'variations': 'Ụdịdị',
        'colors': 'Àgwà',
        'size': 'Nnukwu',
        'quantity': 'Ọnụọgụ',
        'subtotal': 'Ngụkọta obere',
        'total': 'Ngụkọta ọnụ ahịa',
        'shippingFee': 'Ọnụ ego ihekata',
        'taxFee': 'Ọnụ ego ụtụ isi',
        'paymentMethod': 'Ụzọ ụgwọ',
        'billingAddress': 'Adreesị ụgwọ',
        'change': 'Gbanwee',
        'close': 'Mechie',
        'noDataFound': 'Ahụghị data ọ bụla!',
        'youMightLike': 'Ị nwere ike ịhụn\'anya',
        'featuredBrands': 'Akara ngosi a họpụtara',
        'apply': 'Tinye',
        'clear': 'Hichapụ',
        'filter': 'Lọchaa',
        'sortBy': 'Hazịe site na',
        'priceLowest': 'Ọnụ ahịa: Ala ruo Elu',
        'priceHighest': 'Ọnụ ahịa: Elu ruo Ala',
        'newest': 'Ọhụrụ karịa',
        'popular': 'A ma ama',
        'rating': 'Ntinye ọnụ',
        'ratingAndShare': 'Ntinye ọnụ & Kekọrịta',
        'share': 'Kekọrịta',
        'writeReview': 'Dee nyocha',
        'submitReview': 'Nyefee nyocha',
        'rateYourPurchases': 'Tinye ọnụ n\'azụmahịa gị',
        'ratingsFromVerifiedPurchases': 'Ntinye ọnụ na nyocha si ndị zụtara ngwongwo a.',
        'noReviewsYet': 'Enweghị nyocha ka.',
        'alreadyReviewed': 'Ị enyochaala ngwongwo a.',
        'replyToReview': 'Zaghachi nyocha',
        'writeYourReply': 'Dee zaghachi gị...',
        'shopRating': 'Ntinye ọnụ ahịa',
        'lowStock': 'Stock dị ntakịrị',
        'lowStockWarning': 'Naanị #n fọdụrụ n\'ọchịchọ',
        'showMore': 'Zipụta ọzọ',
        'showLess': 'Zipụta ntakịrị',
        'readMore': 'Gụọ ọzọ',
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
        'title': 'Profaịlụ',
        'accountDetails': 'Nkọwa akaụntụ',
        'username': 'Aha ndị ọrụ',
        'email': 'Ozi-email',
        'currency': 'Ego',
        'language': 'Asụsụ',
        'deleteAccount': 'Hichapụ akaụntụ',
        'editUsername': 'Dezie aha ndị ọrụ',
        'save': 'Chekwa',
        'usernameEmpty': 'Aha ndị ọrụ enweghị ike ịbụ ofe',
        'selectCurrency': 'Họọrọ ego',
        'selectLanguage': 'Họọrọ asụsụ',
        'english': 'English',
        'french': 'Français',
        'ig': 'Igbo',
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
        'account': 'Akaụntụ',
        'myEasyriz': 'Easyriz m',
        'myAddresses': 'Adreesị m',
        'myAddressesSub': 'Tọọ adreesị nnyefe',
        'myCart': 'Baskit m',
        'myCartSub': 'Jikwa ihe ndị dị n\'ọkpọ',
        'myOrders': 'Iwu m',
        'myOrdersSub': 'Soro ọnọdụ na akụkọ iwu gị',
        'goToShop': 'Gaa ahịa m',
        'signIn': 'Banye',
        'signUp': 'Dedenye',
        'logout': 'Pụọ',
        'appVersion': 'Ụdị app',
        'build': 'Mepụta',
        'preferences': 'Mmasị',
        'biometricSignIn': 'Banye site na biometric',
        'biometricSignInSub': 'Jiri mkpịsị aka ma ọ bụ ihu ID iji meghee app',
        'biometricConfirmEnable': 'Kwenye iji kpọ banye biometric',
        'biometricUnlock': 'Meghee site na biometric',
        'biometricUnlockPrompt': 'Jiri biometric gị iji meghee EasyRiz',
        'biometricFailed': 'Nleba biometric dajọrọ',
        'signInWithPassword': 'Banye site na okwuntughe kama',
        'welcomeBack': 'Nnọọ ọzọ',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String noCurrencyProducts(String currency) {
    return 'Enweghị ngwongwo dị maka $currency. Gbanwee ego gị n\'ntọala profaịlụ.';
  }

  @override
  String noCurrencyProductsIn(String context, String currency) {
    return 'Enweghị ngwongwo dị na $context maka $currency.';
  }

  @override
  String get selectLanguage => 'Họọrọ asụsụ';

  @override
  String get language => 'Asụsụ';

  @override
  String get homeAppbarTitle => 'Ụbọchị ọma maka ịzụ ahịa?';

  @override
  String get homeAppbarSubTitle => 'Ịlele ahịa na-emerụ ihe';

  @override
  String get searchProducts => 'Chọọ ngwongwo ...';

  @override
  String get searchBrands => 'Chọọ akara ngosi ...';

  @override
  String get checkProductsByShop => 'Lelee ngwongwo site na ahịa';

  @override
  String get orDivider => 'ma ọ bụ';

  @override
  String get continueWithGoogle => 'Gaa n\'ihu na Google';

  @override
  String get noAccount => 'Enweghị akaụntụ? ';

  @override
  String get goToAppMenu => 'Menu app';

  @override
  String get goToAppMenuPrefix => 'Gaa na ';

  @override
  String get installAppBannerMessage => 'Get the EasyRiz app for a better experience';

  @override
  String get installAppBannerAction => 'Get the app';

  @override
  String get installAppBannerDismiss => 'Dismiss';
}
