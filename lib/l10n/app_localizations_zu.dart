// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Zulu (`zu`).
class AppLocalizationsZu extends AppLocalizations {
  AppLocalizationsZu([String locale = 'zu']) : super(locale);

  @override
  String get helloWorld => 'Sawubona Mhlaba!';

  @override
  String get amount => 'Inani';

  @override
  String get code404 => 'Siyaphi manje';

  @override
  String get code404b => 'Sathatha kanjani indlela engaqedwanga';

  @override
  String nSideBarItems(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'media': 'Imidiya',
        'categories': 'Izigaba',
        'banners': 'Izibhengezo',
        'products': 'Imikhiqizo',
        'orders': 'Izincomo',
        'brands': 'Amalebuli',
        'customers': 'Abasebenzisi',
        'settings': 'Izilungiselelo',
        'profile': 'Iphrofayili',
        'logout': 'Phuma',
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
        '0': 'Awekho amalebuli atholakele.',
        '1': 'Ilebuli',
        'name': 'Igama Lelebuli',
        'create': 'Dala Ilebuli',
        'select1': 'Khetha ilebuli',
        'select2': 'Khetha amalebuli',
        'new': 'Ilebuli Elisha',
        'update': 'Buyekeza Ilebuli',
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
        '0': 'Azikho izibhengezo ezitholakele.',
        '1': 'Isibhengezi',
        'name': 'Igama Lesibhengezi',
        'title': 'Isihloko Sesibhengezi',
        'create': 'Dala Isibhengezi',
        'select1': 'Khetha isibhengezi',
        'select2': 'Khetha izibhengezo',
        'new': 'Isibhengezi Esisha',
        'update': 'Buyekeza Isibhengezi',
        'image': 'Isithombe Sesibhengezi',
        'url': 'I-URL Yokukhomba',
        'active': 'Iyasebenza',
        'startDate': 'Usuku Lokuqala',
        'endDate': 'Usuku Lokugcina',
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
        '0': 'Azikho izigaba ezitholakele.',
        '1': 'Isigaba',
        'name': 'Igama Lesigaba',
        'create': 'Dala Isigaba',
        'select1': 'Khetha isigaba',
        'select2': 'Khetha izigaba',
        'new': 'Isigaba Esisha',
        'update': 'Buyekeza Isigaba',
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
        '0': 'Azikho izincomo ezitholakele.',
        '1': 'Isincomo',
        'number': 'Inombolo Yesincomo',
        'create': 'Dala Isincomo',
        'select1': 'Khetha isincomo',
        'select2': 'Khetha izincomo',
        'new': 'Isincomo Esisha',
        'update': 'Buyekeza Isincomo',
        'orderStatus': 'Isimo Sesincomo',
        'orderDate': 'Usuku Lwesincomo',
        'orderTotal': 'Isamba Sesincomo',
        'customer': 'Umthengi',
        'items': 'Izinto',
        'pending': 'Ilindile',
        'processing': 'Iyenziwa',
        'shipped': 'Ithunyelwe',
        'delivered': 'Ifikile',
        'cancelled': 'Ikhanselihwe',
        'statusColumn': 'Isimo',
        'ordersColumn': 'Izincomo',
        'totalsColumn': 'Isamba',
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
        '0': 'Abakho abathengi abatholakele.',
        '1': 'Umthengi',
        'name': 'Igama Lomthengi',
        'email': 'I-imeyili',
        'phone': 'Ucingo',
        'address': 'Ikheli',
        'create': 'Dala Umthengi',
        'select1': 'Khetha umthengi',
        'select2': 'Khetha abathengi',
        'new': 'Umthengi Omusha',
        'update': 'Buyekeza Umthengi',
        'details': 'Imininingwane Yomthengi',
        'contact': 'Imininingwane Yokuxhumana',
        'shipping': 'Ikheli Lokuthumela',
        'billing': 'Ikheli Lokukhokha',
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
        '0': 'Awekho imikhiqizo etholakele.',
        '1': 'Umkhiqizo',
        'name': 'Igama Lomkhiqizo',
        'title': 'Isihloko Somkhiqizo',
        'description': 'Incazelo',
        'price': 'Intengo',
        'salePrice': 'Intengo Yokuthengisa',
        'stock': 'Isitoko',
        'sku': 'I-SKU',
        'create': 'Dala Umkhiqizo',
        'select1': 'Khetha umkhiqizo',
        'select2': 'Khetha imikhiqizo',
        'new': 'Umkhiqizo Omusha',
        'update': 'Buyekeza Umkhiqizo',
        'edit': 'Hlela Umkhiqizo',
        'image': 'Isithombe Somkhiqizo',
        'images': 'Izithombe Zomkhiqizo',
        'thumbnail': 'Isithombe Esincane',
        'brand': 'Ilebuli',
        'category': 'Isigaba',
        'categories': 'Izigaba',
        'variations': 'Izinhlobo',
        'attributes': 'Izici',
        'creating': 'Kudalwa Umkhiqizo',
        'congratulations': 'Halala',
        'goToProducts': 'Yiya Emisebenzini',
        'removeVariations': 'Susa Izinhlobo',
        'generateVariations': 'Khiqiza Izinhlobo',
        'generateVariationsMessage': 'Uma izinhlobo sezidaliwe, awukwazi ukwengeza izici ezengeziwe. Ukuze ungeze izici ezengeziwe, kufanele ususe noma iyiphi yezici.',
        'generate': 'Khiqiza',
        'thumbnailImage': 'Isithombe Esincane',
        'additionalImages': 'Izithombe Ezengeziwe',
        'sold': 'Kuthengiswe',
        'productDate': 'Usuku',
        'actions': 'Izenzo',
        'stockPricing': 'Isitoko Nentengo',
        'allImages': 'Zonke Izithombe Zomkhiqizo',
        'basicInformation': 'Ulwazi Oluyisisekelo',
        'productTitle': 'Isihloko Somkhiqizo',
        'productDescription': 'Incazelo Yomkhiqizo',
        'addProductDescription': 'Faka Incazelo Yomkhiqizo lapha...',
        'productThumbnail': 'Isithombe Esincane Somkhiqizo',
        'addThumbnail': 'Faka Isithombe Esincane',
        'updateThumbnail': 'Buyekeza Isithombe Esincane',
        'productType': 'Uhlobo Lomkhiqizo',
        'single': 'Olulodwa',
        'variable': 'Olushintshashintsha',
        'selectCategories': 'Khetha Izigaba',
        'productVariations': 'Izinhlobo Zomkhiqizo',
        'noVariations': 'Azikho izinhlobo ezengeziwe kulomkhiqizo',
        'visibility': 'Ukubonakala',
        'discard': 'Lahla',
        'saveChanges': 'Gcina Izinguquko',
        'selectBrand': 'Sicela ukhethe ilebuli yalomkhiqizo',
        'selectThumbnail': 'Sicela ungeze isithombe esincane kulomkhiqizo',
        'variationDataError': 'Sicela uhlole idatha yezinhlobo zakho — amasimu athile awahloniphi',
        'variationRowError': 'Inhlobo #n inedatha engahloniphi noma engekho',
        'productDataAndVariations': 'Idatha Yomkhiqizo, Izici Nezinhlobo',
        'productCategories': 'Izigaba Zomkhiqizo',
        'uploadingProduct': 'Linda, umkhiqizo wakho uyalayishwa...',
        'updatingProduct': 'Linda, umkhiqizo wakho uyabuyekezwa...',
        'productCreated': 'Umkhiqizo wakho udalwe!',
        'productUpdated': 'Umkhiqizo wakho ubuyekezwe!',
        'unsavedAttributeWarning': 'Unombhalo wezici ongagcinwanga. Sicela ucindezele Faka noma usehlise insimu ngaphambi kokuhambisa.',
        'selectCategory': 'Sicela ukhethe okungenani isigaba esisodwa salomkhiqizo',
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
        '0': 'Ayikho imidiya etholakele.',
        '1': 'Imidiya',
        'upload': 'Layisha Imidiya',
        'selectMedia': 'Khetha Imidiya',
        'folder': 'Ifolda',
        'file': 'Ifayili',
        'image': 'Isithombe',
        'video': 'Ividiyo',
        'document': 'Idokhumenti',
        'selectImages': 'Khetha Izithombe',
        'uploadImages': 'Layisha Izithombe',
        'selectFolder': 'Khetha Ifolda',
        'selectFolderMessage': 'Sicela ukhethe ifolda yokulayisha izithombe',
        'uploadConfirm': 'Uqinisekile ukuthi ufuna ukulayisha zonke izithombe?',
        'uploading': 'Kulayishwa Izithombe',
        'uploadingMessage': 'Linda, izithombe zakho ziyalayishwa...',
        'deleteConfirm': 'Uqinisekile ukuthi ufuna ukususa lesi sithombe?',
        'uploadError': 'Kuye kwaba nenkinga ngenkathi ulayisha izithombe zakho',
        'dragDrop': 'Hudula Futhi Ulahlele Izithombe lapha',
        'addImages': 'Faka Izithombe',
        'loadError': 'Iphutha ekuthola izithombe esizindeni sedatha',
        'deleteSuccess': 'Isithombe sisusiwe ngempumelelo esitoreji',
        'deleteError': 'Ukususa isithombe kuhlulekile',
        'selectImageSource': 'Khetha Umthombo Wesithombe',
        'takePhoto': 'Thatha Isithombe',
        'fromGallery': 'Khetha Egalerini',
        'mediaLibrary': 'Umtapo Wemidiya',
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
        '0': 'Azikho izilungiselelo ezitholakele',
        '1': 'Isilungiselelo',
        'all': 'Izilungiselelo Zebhizinisi',
        'free': 'Umkhawulo Wokuposa Mahhala',
        'tax': 'Izinga Lentela',
        'shipping': 'Izindleko Zokuthumela',
        'shopActive': 'Isitolo Sivulekile',
        'shopInactive': 'Isitolo Sivaliwe',
        'shopActiveDescription': 'Uma sivaliwe, isitolo namikhiqizo kufihliwe kubo abathengi.',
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
        '0': 'Ayikho iphrofayili etholakele',
        '1': 'Iphrofayili',
        'uname': 'Igama Lomsebenzisi',
        'status': 'Isimo',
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
        'title': 'Ibhodi Lokugcwalisa',
        'salesTotal': 'Isamba Sokuthengisa',
        'averageSales': 'Inani Eliphakathi Lesincomo',
        'totalOrders': 'Izincomo Eziphelele',
        'activeProducts': 'Imikhiqizo Esebenzayo',
        'visitors': 'Izivakashi',
        'sinceLastMonth': 'Kusukela nyanga edlule',
        'noData': '--',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String get create => 'Dala';

  @override
  String get cancel => 'Khansela';

  @override
  String get confirm => 'Qinisekisa';

  @override
  String get save => 'Gcina';

  @override
  String get update => 'Buyekeza';

  @override
  String get featured => 'Okukhethiwe';

  @override
  String get name => 'Igama';

  @override
  String get bizname => 'Igama Lebhizinisi';

  @override
  String get searchHere => 'Sesha lapha';

  @override
  String get error => 'Iphutha';

  @override
  String get success => 'Impumelelo';

  @override
  String get actions => 'Izenzo';

  @override
  String get date => 'Usuku';

  @override
  String get role => 'Indima';

  @override
  String get registered => 'Kubhalisiwe';

  @override
  String get fetchDataError => 'Kuye kwaba nephutha ngenkathi kutholwa idatha!';

  @override
  String get deleteItemError => 'Kuye kwaba nephutha ngenkathi isuswa into!';

  @override
  String get updateItemError => 'Kuye kwaba nephutha ngenkathi ibuyekezwa into!';

  @override
  String get createItemError => 'Kuye kwaba nephutha ngenkathi idalwa into!';

  @override
  String get deleteItem => 'Susa Into';

  @override
  String get deleteAsk => 'Uqinisekile ukuthi ufuna ukususa lento?';

  @override
  String get itemDeleted => 'Into isusiwe';

  @override
  String get deleteSuccess => 'Into isusiwe ngempumelelo';

  @override
  String get updateSuccess => 'Into ibuyekezwe ngempumelelo';

  @override
  String get createSuccess => 'Into idalwe ngempumelelo';

  @override
  String nFrontshop(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'home': 'Ikhaya',
        'store': 'Isitolo',
        'wishlist': 'Uhlu Lwezifiso',
        'profile': 'Iphrofayili',
        'search': 'Sesha',
        'cart': 'Inqola',
        'checkout': 'Khokha',
        'checkoutAmount': 'Khokha',
        'orders': 'Izincomo Zami',
        'productDetails': 'Imininingwane Yomkhiqizo',
        'reviews': 'Izibuyekezo',
        'reviewsAndRatings': 'Izibuyekezo Namalinganiso',
        'brands': 'Amalebuli',
        'shops': 'Izitolo',
        'brandsAndShops': 'Amalebuli Nezitolo',
        'categories': 'Izigaba',
        'popularCategories': 'Izigaba Ezidumile',
        'allProducts': 'Imikhiqizo Yonke',
        'featuredProducts': 'Imikhiqizo Okukhethiwe',
        'popularProducts': 'Imikhiqizo Edumile',
        'specialOffer': 'Isiphesheli Esikhethekile',
        'viewAll': 'Bona Konke',
        'addToCart': 'Faka Enqoleni',
        'buyNow': 'Thenga Manje',
        'placeOrder': 'Beka Isincomo',
        'orderReview': 'Ukubuyekeza Isincomo',
        'orderSuccess': 'Impumelelo! Isincomo sakho sibekiwe',
        'price': 'Intengo',
        'stock': 'Isitoko',
        'status': 'Isimo',
        'inStock': 'Kukhona Esitokweni',
        'outOfStock': 'Akusekho Esitokweni',
        'description': 'Incazelo',
        'attributes': 'Izici',
        'variations': 'Inhlobo',
        'colors': 'Imibala',
        'size': 'Usayizi',
        'quantity': 'Inani',
        'subtotal': 'Isamba Esincane',
        'total': 'Intengo Ephelele',
        'shippingFee': 'Imali Yokuthumela',
        'taxFee': 'Imali Yentela',
        'paymentMethod': 'Indlela Yokukhokha',
        'billingAddress': 'Ikheli Lokukhokha',
        'change': 'Shintsha',
        'close': 'Vala',
        'noDataFound': 'Ayikho idatha etholakele!',
        'youMightLike': 'Ungathanda',
        'featuredBrands': 'Amalebuli Okukhethiwe',
        'apply': 'Faka',
        'clear': 'Sula',
        'filter': 'Hlunga',
        'sortBy': 'Hlukanisa Ngo',
        'priceLowest': 'Intengo: Phansi Kuya Phezulu',
        'priceHighest': 'Intengo: Phezulu Kuya Phansi',
        'newest': 'Entsha',
        'popular': 'Edumile',
        'rating': 'Isilinganiso',
        'ratingAndShare': 'Isilinganiso Nokwabelana',
        'share': 'Yabelana',
        'writeReview': 'Bhala Isibuyekezo',
        'submitReview': 'Hambisa Isibuyekezo',
        'rateYourPurchases': 'Linganisa izinto zakho ozithenga',
        'ratingsFromVerifiedPurchases': 'Amalinganiso nezibuyekezo avela kubantu abathenge lomkhiqizo.',
        'noReviewsYet': 'Azikho izibuyekezo okwamanje.',
        'alreadyReviewed': 'Usuhlole lomkhiqizo kakade.',
        'replyToReview': 'Phendula isibuyekezo',
        'writeYourReply': 'Bhala impendulo yakho...',
        'shopRating': 'Isilinganiso Sesitolo',
        'lowStock': 'Isitoko esincane',
        'lowStockWarning': 'Kukhona kuphela #n esitokweni',
        'showMore': 'Bonisa okunye',
        'showLess': 'Bonisa okuncane',
        'readMore': 'Funda okunye',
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
        'title': 'Iphrofayili',
        'accountDetails': 'Imininingwane Ye-akhawunti',
        'username': 'Igama Lomsebenzisi',
        'email': 'I-imeyili',
        'currency': 'Imali',
        'language': 'Ulimi',
        'deleteAccount': 'Susa I-akhawunti',
        'editUsername': 'Hlela Igama Lomsebenzisi',
        'save': 'Gcina',
        'usernameEmpty': 'Igama lomsebenzisi alikwazi ukuba ngofile',
        'selectCurrency': 'Khetha Imali',
        'selectLanguage': 'Khetha Ulimi',
        'english': 'English',
        'french': 'Français',
        'zu': 'isiZulu',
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
        'account': 'I-akhawunti',
        'myEasyriz': 'I-Easyriz Yami',
        'myAddresses': 'Amakheli Ami',
        'myAddressesSub': 'Misa ikheli lokuhambisa',
        'myCart': 'Inqola Yami',
        'myCartSub': 'Phatha izinto ezisenqoleni',
        'myOrders': 'Izincomo Zami',
        'myOrdersSub': 'Landelela isimo neshistri sesincomo sakho',
        'goToShop': 'Yiya esitolo sami',
        'signIn': 'Ngena',
        'signUp': 'Bhalisa',
        'logout': 'Phuma',
        'appVersion': 'Inguqulo Ye-app',
        'build': 'Yakha',
        'preferences': 'Izifiso',
        'biometricSignIn': 'Ngena ngebhayometrikhi',
        'biometricSignInSub': 'Sebenzisa izigxivizo zeminwe noma i-Face ID ukuvula uhlelo',
        'biometricConfirmEnable': 'Qinisekisa ukuvula ukungena ngebhayometrikhi',
        'biometricUnlock': 'Vula ngebhayometrikhi',
        'biometricUnlockPrompt': 'Sebenzisa ibhayometrikhi yakho ukuvula i-EasyRiz',
        'biometricFailed': 'Ukungena ngebhayometrikhi kuhlulekile',
        'signInWithPassword': 'Ngena ngephasiwedi esikhundleni',
        'welcomeBack': 'Wamukelekile futhi',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String noCurrencyProducts(String currency) {
    return 'Ayikho imikhiqizo etholakalayo nge-$currency. Shintsha imali yakho ezilungiselelo zephrofayili.';
  }

  @override
  String noCurrencyProductsIn(String context, String currency) {
    return 'Ayikho imikhiqizo ku-$context nge-$currency.';
  }

  @override
  String get selectLanguage => 'Khetha Ulimi';

  @override
  String get language => 'Ulimi';

  @override
  String get homeAppbarTitle => 'Usuku oluhle lokushopa?';

  @override
  String get homeAppbarSubTitle => 'Ukubuka ifasitela akunamonakalo';

  @override
  String get searchProducts => 'Sesha imikhiqizo ...';

  @override
  String get searchBrands => 'Sesha amalebuli ...';

  @override
  String get checkProductsByShop => 'Hlola imikhiqizo ngesitolo';

  @override
  String get orDivider => 'noma';

  @override
  String get continueWithGoogle => 'Qhubeka ne-Google';

  @override
  String get noAccount => 'Awunayo i-akhawunti? ';

  @override
  String get goToAppMenu => 'Imenyu Ye-app';

  @override
  String get goToAppMenuPrefix => 'Yiya ku-';

  @override
  String get installAppBannerMessage => 'Get the EasyRiz app for a better experience';

  @override
  String get installAppBannerAction => 'Get the app';

  @override
  String get installAppBannerDismiss => 'Dismiss';
}
