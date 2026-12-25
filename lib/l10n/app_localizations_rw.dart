// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kinyarwanda (`rw`).
class AppLocalizationsRw extends AppLocalizations {
  AppLocalizationsRw([String locale = 'rw']) : super(locale);

  @override
  String get helloWorld => 'Mwiriwe!';

  @override
  String get amount => 'Umubare';

  @override
  String get code404 => 'Tugiye he ubu';

  @override
  String get code404b => 'Bite twinjiye mu nyubako itarangira';

  @override
  String nSideBarItems(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'media': 'Amashusho',
        'categories': 'Ibyiciro',
        'banners': 'Amabendera',
        'products': 'Ibicuruzwa',
        'orders': 'Amabwiriza',
        'brands': 'Amakirwa',
        'customers': 'Abakoresha',
        'settings': 'Igenamiterere',
        'profile': 'Umwirondoro',
        'logout': 'Sohoka',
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
        '0': 'Nta makirwa yabonetse.',
        '1': 'Ikirenga',
        'name': 'Izina ry\'ikirenga',
        'create': 'Shiraho ikirenga',
        'select1': 'Hitamo ikirenga',
        'select2': 'Hitamo amakirwa',
        'new': 'Ikirenga gishya',
        'update': 'Vugurura ikirenga',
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
        '0': 'Nta mabendera yabonetse.',
        '1': 'Ibendera',
        'name': 'Izina ry\'ibendera',
        'title': 'Umutwe w\'ibendera',
        'create': 'Shiraho ibendera',
        'select1': 'Hitamo ibendera',
        'select2': 'Hitamo amabendera',
        'new': 'Ibendera rishya',
        'update': 'Vugurura ibendera',
        'image': 'Ishusho y\'ibendera',
        'url': 'URL y\'intego',
        'active': 'Gikorera',
        'startDate': 'Itariki yo gutangira',
        'endDate': 'Itariki yo gusoza',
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
        '0': 'Nta byiciro byabonetse.',
        '1': 'Icyiciro',
        'name': 'Izina ry\'icyiciro',
        'create': 'Shiraho icyiciro',
        'select1': 'Hitamo icyiciro',
        'select2': 'Hitamo ibyiciro',
        'new': 'Icyiciro gishya',
        'update': 'Vugurura icyiciro',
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
        '0': 'Nta mabwiriza yabonetse.',
        '1': 'Itegeko',
        'number': 'Nomero y\'itegeko',
        'create': 'Shiraho itegeko',
        'select1': 'Hitamo itegeko',
        'select2': 'Hitamo amabwiriza',
        'new': 'Itegeko rishya',
        'update': 'Vugurura itegeko',
        'orderStatus': 'Imimerere y\'itegeko',
        'orderDate': 'Itariki y\'itegeko',
        'orderTotal': 'Igiteranyo cy\'itegeko',
        'customer': 'Umukiriya',
        'items': 'Ibintu',
        'pending': 'Bitegereje',
        'processing': 'Bikorwa',
        'shipped': 'Byoherejwe',
        'delivered': 'Byagezwe',
        'cancelled': 'Byahagaritswe',
        'statusColumn': 'Imimerere',
        'ordersColumn': 'Amabwiriza',
        'totalsColumn': 'Igiteranyo',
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
        '0': 'Nta bakiriya babonetse.',
        '1': 'Umukiriya',
        'name': 'Izina ry\'umukiriya',
        'email': 'Imeyili',
        'phone': 'Telefoni',
        'address': 'Aderesi',
        'create': 'Shiraho umukiriya',
        'select1': 'Hitamo umukiriya',
        'select2': 'Hitamo abakiriya',
        'new': 'Umukiriya mushya',
        'update': 'Vugurura umukiriya',
        'details': 'Amakuru y\'umukiriya',
        'contact': 'Amakuru yo gutumanahana',
        'shipping': 'Aderesi yo kohereza',
        'billing': 'Aderesi yo kwishyura',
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
        '0': 'Nta bicuruzwa byabonetse.',
        '1': 'Igicuruzwa',
        'name': 'Izina ry\'igicuruzwa',
        'title': 'Umutwe w\'igicuruzwa',
        'description': 'Ibisobanuro',
        'price': 'Igiciro',
        'salePrice': 'Igiciro cy\'igurisha',
        'stock': 'Ububiko',
        'sku': 'SKU',
        'create': 'Shiraho igicuruzwa',
        'select1': 'Hitamo igicuruzwa',
        'select2': 'Hitamo ibicuruzwa',
        'new': 'Igicuruzwa gishya',
        'update': 'Vugurura igicuruzwa',
        'edit': 'Hindura igicuruzwa',
        'image': 'Ishusho y\'igicuruzwa',
        'images': 'Amashusho y\'igicuruzwa',
        'thumbnail': 'Ifoto nto',
        'brand': 'Ikirenga',
        'category': 'Icyiciro',
        'categories': 'Ibyiciro',
        'variations': 'Impinduka',
        'attributes': 'Ibiranga',
        'creating': 'Gukora igicuruzwa',
        'congratulations': 'Congratulations',
        'goToProducts': 'Jya ku bicuruzwa',
        'removeVariations': 'Kura impinduka',
        'generateVariations': 'Kora impinduka',
        'generateVariationsMessage': 'Nk\'uko impinduka zishyizweho, ntushobora kongerera ibindi biranga. Kugira ngo wongerera ibindi biranga, ugomba gusiba kimwe mu biranga.',
        'generate': 'Kora',
        'thumbnailImage': 'Ifoto nto',
        'additionalImages': 'Amashusho yongeye',
        'sold': 'Ibigurishijwe',
        'productDate': 'Itariki',
        'actions': 'Ibikorwa',
        'stockPricing': 'Ububiko & Igiciro',
        'allImages': 'Amashusho yose y\'igicuruzwa',
        'basicInformation': 'Amakuru shingiro',
        'productTitle': 'Umutwe w\'igicuruzwa',
        'productDescription': 'Ibisobanuro by\'igicuruzwa',
        'addProductDescription': 'Injiza ibisobanuro by\'igicuruzwa hano...',
        'productThumbnail': 'Ifoto nto y\'igicuruzwa',
        'addThumbnail': 'Ongeraho ifoto nto',
        'updateThumbnail': 'Vugurura ifoto nto',
        'productType': 'Ubwoko bw\'igicuruzwa',
        'single': 'Kimwe',
        'variable': 'Gifite impinduka',
        'selectCategories': 'Hitamo ibyiciro',
        'productVariations': 'Impinduka z\'igicuruzwa',
        'noVariations': 'Nta mpinduka zashyizweho kuri iki gicuruzwa',
        'visibility': 'Kuboneka',
        'discard': 'Sinya',
        'saveChanges': 'Bika impinduka',
        'selectBrand': 'Hitamo ikirenga kuri iki gicuruzwa',
        'selectThumbnail': 'Ongeraho ifoto nto kuri iki gicuruzwa',
        'variationDataError': 'Reba amakuru y\'impinduka yawe — imwe mu mirima ntiyujuje',
        'variationRowError': 'Impinduka #n ifite amakuru atangwa cyangwa agabanyijemo',
        'productDataAndVariations': 'Amakuru y\'igicuruzwa, Ibiranga n\'impinduka',
        'productCategories': 'Ibyiciro by\'igicuruzwa',
        'uploadingProduct': 'Gumya, igicuruzwa cyawe gishyirwa hejuru…',
        'updatingProduct': 'Gumya, igicuruzwa cyawe giravugururwa…',
        'productCreated': 'Igicuruzwa cyawe cyashyizweho!',
        'productUpdated': 'Igicuruzwa cyawe cavugururiwe!',
        'unsavedAttributeWarning': 'Ufite inyandiko y\'uburanga itabitswe. Kanda Ongeraho cyangwa sunika inyandiko mbere yo kohereza.',
        'selectCategory': 'Hitamo byibura icyiciro kimwe kuri iki gicuruzwa',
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
        '0': 'Nta mashusho yabonetse.',
        '1': 'Amashusho',
        'upload': 'Ohereza amashusho',
        'selectMedia': 'Hitamo amashusho',
        'folder': 'Ifoderi',
        'file': 'Dosiye',
        'image': 'Ishusho',
        'video': 'Videwo',
        'document': 'Inyandiko',
        'selectImages': 'Hitamo amashusho',
        'uploadImages': 'Ohereza amashusho',
        'selectFolder': 'Hitamo ifoderi',
        'selectFolderMessage': 'Hitamo ifoderi yo kohereza amashusho',
        'uploadConfirm': 'Urashaka kohereza amashusho yose?',
        'uploading': 'Kohereza amashusho',
        'uploadingMessage': 'Gumya, amashusho yawe akoherezwa...',
        'deleteConfirm': 'Urashaka gusiba iki gishusho?',
        'uploadError': 'Habaye ikosa mu gukohereza amashusho yawe',
        'dragDrop': 'Kurura no gushyira amashusho hano',
        'addImages': 'Ongeraho amashusho',
        'loadError': 'Ikosa mu kubona amashusho mu bubiko',
        'deleteSuccess': 'Ishusho isibwe neza mu bubiko',
        'deleteError': 'Gusiba ishusho byanze',
        'selectImageSource': 'Hitamo inkomoko y\'ishusho',
        'takePhoto': 'Fota',
        'fromGallery': 'Hitamo mu bubiko bw\'amashusho',
        'mediaLibrary': 'Ububiko bw\'amashusho',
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
        '0': 'Nta miterere yabonetse',
        '1': 'Igenamiterere',
        'all': 'Igenamiterere ry\'ubucuruzi',
        'free': 'Umubare w\'ubutumwa bw\'ubuntu',
        'tax': 'Igipimo cy\'umusoro',
        'shipping': 'Igiciro co kohereza',
        'shopActive': 'Iduka rirakora',
        'shopInactive': 'Iduka ntirikora',
        'shopActiveDescription': 'Igihe ridakora, iduka n\'ibicuruzwa birabisirwa kubakiriya.',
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
        '0': 'Nta mwirondoro wabonetse',
        '1': 'Umwirondoro',
        'uname': 'Izina ry\'ukoresha',
        'status': 'Imimerere',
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
        'title': 'Ikibaho',
        'salesTotal': 'Igiteranyo cy\'igurishwa',
        'averageSales': 'Igiciro gisanzwe cy\'itegeko',
        'totalOrders': 'Amabwiriza yose',
        'activeProducts': 'Ibicuruzwa birakora',
        'visitors': 'Abashyitsi',
        'sinceLastMonth': 'Kuva ukwezi gushize',
        'noData': '--',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String get create => 'Shiraho';

  @override
  String get cancel => 'Hagarika';

  @override
  String get confirm => 'Emeza';

  @override
  String get save => 'Bika';

  @override
  String get update => 'Vugurura';

  @override
  String get featured => 'Yatangwa';

  @override
  String get name => 'Izina';

  @override
  String get bizname => 'Izina ry\'ubucuruzi';

  @override
  String get searchHere => 'Shakisha hano';

  @override
  String get error => 'Ikosa';

  @override
  String get success => 'Byagenze neza';

  @override
  String get actions => 'Ibikorwa';

  @override
  String get date => 'Itariki';

  @override
  String get role => 'Uruhare';

  @override
  String get registered => 'Yiyandikishije';

  @override
  String get fetchDataError => 'Habaye ikosa mu gufata amakuru!';

  @override
  String get deleteItemError => 'Habaye ikosa mu gusiba ikintu!';

  @override
  String get updateItemError => 'Habaye ikosa mu guvugurura ikintu!';

  @override
  String get createItemError => 'Habaye ikosa mu gushiraho ikintu!';

  @override
  String get deleteItem => 'Siba ikintu';

  @override
  String get deleteAsk => 'Urashaka gusiba iki kintu?';

  @override
  String get itemDeleted => 'Ikintu casibwe';

  @override
  String get deleteSuccess => 'Ikintu casibwe neza';

  @override
  String get updateSuccess => 'Ikintu cavugururiwe neza';

  @override
  String get createSuccess => 'Ikintu cashyizweho neza';

  @override
  String nFrontshop(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'home': 'Ahabanza',
        'store': 'Iduka',
        'wishlist': 'Ibifuzwa',
        'profile': 'Umwirondoro',
        'search': 'Shakisha',
        'cart': 'Agashishwa',
        'checkout': 'Kwishyura',
        'checkoutAmount': 'Kwishyura',
        'orders': 'Amabwiriza yanjye',
        'productDetails': 'Amakuru y\'igicuruzwa',
        'reviews': 'Ibitekerezo',
        'reviewsAndRatings': 'Ibitekerezo & Amanota',
        'brands': 'Amakirwa',
        'shops': 'Amaduka',
        'brandsAndShops': 'Amakirwa n\'amaduka',
        'categories': 'Ibyiciro',
        'popularCategories': 'Ibyiciro bikunzwe',
        'allProducts': 'Ibicuruzwa byose',
        'featuredProducts': 'Ibicuruzwa by\'intangarugero',
        'popularProducts': 'Ibicuruzwa bikunzwe',
        'specialOffer': 'Itangwa ryihariye',
        'viewAll': 'Reba byose',
        'addToCart': 'Shyira mu gitebo',
        'buyNow': 'Gura ubu',
        'placeOrder': 'Tanga itegeko',
        'orderReview': 'Reba itegeko',
        'orderSuccess': 'Byagenze neza! Itegeko ryawe ryatanzwe',
        'price': 'Igiciro',
        'stock': 'Ububiko',
        'status': 'Imimerere',
        'inStock': 'Biraboneka',
        'outOfStock': 'Ntibiraboneka',
        'description': 'Ibisobanuro',
        'attributes': 'Ibiranga',
        'variations': 'Impinduka',
        'colors': 'Amabara',
        'size': 'Ingano',
        'quantity': 'Umubare',
        'subtotal': 'Igiteranyo cy\'imbere',
        'total': 'Igiciro cyose',
        'shippingFee': 'Amafaranga yo kohereza',
        'taxFee': 'Umusoro',
        'paymentMethod': 'Uburyo bwo kwishyura',
        'billingAddress': 'Aderesi yo kwishyura',
        'change': 'Hindura',
        'close': 'Funga',
        'noDataFound': 'Nta makuru yabonetse!',
        'youMightLike': 'Bishobora kukugwa amaso',
        'featuredBrands': 'Amakirwa y\'intangarugero',
        'apply': 'Shyira',
        'clear': 'Sunika',
        'filter': 'Shungura',
        'sortBy': 'Tarura na',
        'priceLowest': 'Igiciro: Gito kugeza kinini',
        'priceHighest': 'Igiciro: Kinini kugeza gito',
        'newest': 'Bishya',
        'popular': 'Bikunzwe',
        'rating': 'Amanota',
        'ratingAndShare': 'Amanota & Sangira',
        'share': 'Sangira',
        'writeReview': 'Andika igitekerezo',
        'submitReview': 'Ohereza igitekerezo',
        'rateYourPurchases': 'Tanga amanota ku bintu waguze',
        'ratingsFromVerifiedPurchases': 'Amanota n\'ibitekerezo bivuye ku bantu baguriye iki gicuruzwa.',
        'noReviewsYet': 'Nta bitekerezo birabaho.',
        'alreadyReviewed': 'Warasomye iki gicuruzwa.',
        'replyToReview': 'Subiza igitekerezo',
        'writeYourReply': 'Andika igisubizo cyawe...',
        'shopRating': 'Amanota y\'iduka',
        'lowStock': 'Ububiko buke',
        'lowStockWarning': 'Hasigaye gusa #n mu bubiko',
        'showMore': 'Erekana byinshi',
        'showLess': 'Erekana bike',
        'readMore': 'Soma byinshi',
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
        'title': 'Umwirondoro',
        'accountDetails': 'Amakuru y\'konti',
        'username': 'Izina ry\'ukoresha',
        'email': 'Imeyili',
        'currency': 'Ifaranga',
        'language': 'Ururimi',
        'deleteAccount': 'Siba konti',
        'editUsername': 'Hindura izina ry\'ukoresha',
        'save': 'Bika',
        'usernameEmpty': 'Izina ry\'ukoresha ntirashobora kuba ubusa',
        'selectCurrency': 'Hitamo ifaranga',
        'selectLanguage': 'Hitamo ururimi',
        'english': 'English',
        'french': 'Français',
        'rw': 'Kinyarwanda',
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
        'account': 'Konti',
        'myEasyriz': 'Easyriz yanjye',
        'myAddresses': 'Aderesi zanjye',
        'myAddressesSub': 'Shiraho aderesi yo gutumiza',
        'myCart': 'Agashishwa kanjye',
        'myCartSub': 'Genzura ibintu mu gitebo',
        'myOrders': 'Amabwiriza yanjye',
        'myOrdersSub': 'Kurikirana imimerere n\'amateka y\'amabwiriza yawe',
        'goToShop': 'Jya ku iduka ryanjye',
        'signIn': 'Injira',
        'signUp': 'Iyandikishe',
        'logout': 'Sohoka',
        'appVersion': 'Verisiyo y\'igikorezi',
        'build': 'Ubwubatsi',
        'preferences': 'Ibyo nkunda',
        'biometricSignIn': 'Injira n\'ibimenyetso by\'umubiri',
        'biometricSignInSub': 'Koresha igikumwe cyangwa Ishusho y\'Imboni gufungura porogaramu',
        'biometricConfirmEnable': 'Emeza gushoboza kwinjira n\'ibimenyetso by\'umubiri',
        'biometricUnlock': 'Fungura n\'ibimenyetso by\'umubiri',
        'biometricUnlockPrompt': 'Koresha ibimenyetso by\'umubiri byawe gufungura EasyRiz',
        'biometricFailed': 'Kwinjira n\'ibimenyetso by\'umubiri byanze',
        'signInWithPassword': 'Injira n\'ijambo banga aho',
        'welcomeBack': 'Murakaza neza',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String noCurrencyProducts(String currency) {
    return 'Nta bicuruzwa biraboneka muri $currency. Hindura ifaranga ryawe mu igenamiterere ry\'umwirondoro.';
  }

  @override
  String noCurrencyProductsIn(String context, String currency) {
    return 'Nta bicuruzwa muri $context muri $currency.';
  }

  @override
  String get selectLanguage => 'Hitamo ururimi';

  @override
  String get language => 'Ururimi';

  @override
  String get homeAppbarTitle => 'Ni umunsi mwiza wo kugura?';

  @override
  String get homeAppbarSubTitle => 'Kureba ibicuruzwa nta nangiro';

  @override
  String get searchProducts => 'Shakisha ibicuruzwa ...';

  @override
  String get searchBrands => 'Shakisha amakirwa ...';

  @override
  String get checkProductsByShop => 'Reba ibicuruzwa hashingiwe ku iduka';

  @override
  String get orDivider => 'cyangwa';

  @override
  String get continueWithGoogle => 'Komeza na Google';

  @override
  String get noAccount => 'Nufite konti? ';

  @override
  String get goToAppMenu => 'Menu y\'igikorezi';

  @override
  String get goToAppMenuPrefix => 'Jya ku ';

  @override
  String get installAppBannerMessage => 'Get the EasyRiz app for a better experience';

  @override
  String get installAppBannerAction => 'Get the app';

  @override
  String get installAppBannerDismiss => 'Dismiss';
}
