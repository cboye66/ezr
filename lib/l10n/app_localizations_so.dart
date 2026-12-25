// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Somali (`so`).
class AppLocalizationsSo extends AppLocalizations {
  AppLocalizationsSo([String locale = 'so']) : super(locale);

  @override
  String get helloWorld => 'Salaan Adduunka!';

  @override
  String get amount => 'Xaddiga';

  @override
  String get code404 => 'Xagee ayaan halkan ka aadnaa';

  @override
  String get code404b => 'Sidee ayaan dhismaha aan dhammaysnayn ugu soo galnay';

  @override
  String nSideBarItems(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'media': 'Warbaahinta',
        'categories': 'Qeybaha',
        'banners': 'Bandhigyada',
        'products': 'Alaabta',
        'orders': 'Dalabka',
        'brands': 'Calaamadaha',
        'customers': 'Isticmaalayaasha',
        'settings': 'Goobaha',
        'profile': 'Astaamaha',
        'logout': 'Ka bax',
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
        '0': 'Calaamad lama helin.',
        '1': 'Calaamad',
        'name': 'Magaca Calaamadda',
        'create': 'Samee Calaamad',
        'select1': 'Dooro calaamad',
        'select2': 'Dooro calaamado',
        'new': 'Calaamad Cusub',
        'update': 'Cusboonaysii Calaamadda',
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
        '0': 'Bandhig lama helin.',
        '1': 'Bandhig',
        'name': 'Magaca Bandhigga',
        'title': 'Cinwaanka Bandhigga',
        'create': 'Samee Bandhig',
        'select1': 'Dooro bandhig',
        'select2': 'Dooro bandhigyada',
        'new': 'Bandhig Cusub',
        'update': 'Cusboonaysii Bandhigga',
        'image': 'Sawirka Bandhigga',
        'url': 'URL-ka Bartilmaameedka',
        'active': 'Firfircoon',
        'startDate': 'Taariikhda Bilowga',
        'endDate': 'Taariikhda Dhamaadka',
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
        '0': 'Qeyb lama helin.',
        '1': 'Qeyb',
        'name': 'Magaca Qeybta',
        'create': 'Samee Qeyb',
        'select1': 'Dooro qeyb',
        'select2': 'Dooro qeybaha',
        'new': 'Qeyb Cusub',
        'update': 'Cusboonaysii Qeybta',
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
        '0': 'Dalabi lama helin.',
        '1': 'Dalab',
        'number': 'Nambarka Dalabka',
        'create': 'Samee Dalab',
        'select1': 'Dooro dalab',
        'select2': 'Dooro dalabyo',
        'new': 'Dalab Cusub',
        'update': 'Cusboonaysii Dalabka',
        'orderStatus': 'Xaalada Dalabka',
        'orderDate': 'Taariikhda Dalabka',
        'orderTotal': 'Wadarta Dalabka',
        'customer': 'Macmiilka',
        'items': 'Alaabaha',
        'pending': 'Sugaya',
        'processing': 'La Fuliyaa',
        'shipped': 'La Diray',
        'delivered': 'La Gaarsiiiyay',
        'cancelled': 'La Joojiyay',
        'statusColumn': 'Xaalad',
        'ordersColumn': 'Dalabyada',
        'totalsColumn': 'Wadarta',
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
        '0': 'Macmiil lama helin.',
        '1': 'Macmiil',
        'name': 'Magaca Macmiilka',
        'email': 'Emailka',
        'phone': 'Telefoonka',
        'address': 'Cinwaanka',
        'create': 'Samee Macmiil',
        'select1': 'Dooro macmiil',
        'select2': 'Dooro macaamiisha',
        'new': 'Macmiil Cusub',
        'update': 'Cusboonaysii Macmiilka',
        'details': 'Faahfaahinta Macmiilka',
        'contact': 'Xogta Xiriirka',
        'shipping': 'Cinwaanka Dhoofinta',
        'billing': 'Cinwaanka Biilka',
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
        '0': 'Alaab lama helin.',
        '1': 'Alaab',
        'name': 'Magaca Alaabta',
        'title': 'Cinwaanka Alaabta',
        'description': 'Sharaxaad',
        'price': 'Qiimaha',
        'salePrice': 'Qiimaha Iibka',
        'stock': 'Kaydka',
        'sku': 'SKU',
        'create': 'Samee Alaab',
        'select1': 'Dooro alaab',
        'select2': 'Dooro alaabaha',
        'new': 'Alaab Cusub',
        'update': 'Cusboonaysii Alaabta',
        'edit': 'Wax ka beddel Alaabta',
        'image': 'Sawirka Alaabta',
        'images': 'Sawirrada Alaabta',
        'thumbnail': 'Sawirka Yar',
        'brand': 'Calaamad',
        'category': 'Qeyb',
        'categories': 'Qeybaha',
        'variations': 'Isbeddelada',
        'attributes': 'Astaamaha',
        'creating': 'La Samaynayaa Alaabta',
        'congratulations': 'Hambalyo',
        'goToProducts': 'Aad Alaabaha',
        'removeVariations': 'Tirtir Isbeddelada',
        'generateVariations': 'Samee Isbeddelada',
        'generateVariationsMessage': 'Markii la abuuro isbeddelada, kuma dari kartid astaamaha dheeraadka ah. Si aad u darto astaamaha dheeraadka ah, waa inaad tirtirtaa mid ka mid ah astaamaha.',
        'generate': 'Samee',
        'thumbnailImage': 'Sawirka Yar',
        'additionalImages': 'Sawirrada Dheeraadka ah',
        'sold': 'La Iibiyay',
        'productDate': 'Taariikhda',
        'actions': 'Ficilada',
        'stockPricing': 'Kaydka & Qiimaha',
        'allImages': 'Dhammaan Sawirrada Alaabta',
        'basicInformation': 'Macluumaadka Aasaasiga ah',
        'productTitle': 'Cinwaanka Alaabta',
        'productDescription': 'Sharaxaadda Alaabta',
        'addProductDescription': 'Halkan ku dar sharaxaadda alaabta...',
        'productThumbnail': 'Sawirka Yar ee Alaabta',
        'addThumbnail': 'Ku dar Sawirka Yar',
        'updateThumbnail': 'Cusboonaysii Sawirka Yar',
        'productType': 'Nooca Alaabta',
        'single': 'Keliya',
        'variable': 'Kala duwan',
        'selectCategories': 'Dooro Qeybaha',
        'productVariations': 'Isbeddelada Alaabta',
        'noVariations': 'Isbeddel kuma jiro alaabtan',
        'visibility': 'Muuqaalnimada',
        'discard': 'Ka tuur',
        'saveChanges': 'Kaydi Isbeddelada',
        'selectBrand': 'Fadlan dooro calaamad alaabtan',
        'selectThumbnail': 'Fadlan ku dar sawir yar alaabtan',
        'variationDataError': 'Fadlan hubi xogta isbeddelahaaga — xaaladaha qaarkood waa khalad',
        'variationRowError': 'Isbeddelka #n xog khaldan ama maqan ayuu leeyahay',
        'productDataAndVariations': 'Xogta Alaabta, Astaamaha iyo Isbeddelada',
        'productCategories': 'Qeybaha Alaabta',
        'uploadingProduct': 'Sug, alaabta ayaa la saaraya...',
        'updatingProduct': 'Sug, alaabta ayaa la cusboonaysiinayaa...',
        'productCreated': 'Alaabta ayaa la abuuray!',
        'productUpdated': 'Alaabta ayaa la cusboonaysiiyay!',
        'unsavedAttributeWarning': 'Waxaad leedahay qoraal astaan ah oo aan la kaydinin. Fadlan taabo Ku dar ama naadi goobta ka hor inta aan la gudbin.',
        'selectCategory': 'Fadlan dooro ugu yaraan hal qeyb alaabtan',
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
        '0': 'Warbaahinta lama helin.',
        '1': 'Warbaahinta',
        'upload': 'Saar Warbaahinta',
        'selectMedia': 'Dooro Warbaahinta',
        'folder': 'Gal',
        'file': 'Faylka',
        'image': 'Sawir',
        'video': 'Muuqaal',
        'document': 'Dukumiinti',
        'selectImages': 'Dooro Sawirrada',
        'uploadImages': 'Saar Sawirrada',
        'selectFolder': 'Dooro Galka',
        'selectFolderMessage': 'Fadlan dooro galka sawirrada lagu saarayo',
        'uploadConfirm': 'Ma hubtaa inaad rabtaa inaad saartid dhammaan sawirrada?',
        'uploading': 'Sawirrada La Saaro',
        'uploadingMessage': 'Sug, sawirradaadu waa la saaro...',
        'deleteConfirm': 'Ma hubtaa inaad rabtaa inaad tirtirto sawirkan?',
        'uploadError': 'Wax khalad ah ayaa dhacay markii la saari lahaa sawirradaada',
        'dragDrop': 'Halkan ku jiid oo ku sii daa Sawirrada',
        'addImages': 'Ku dar Sawirrada',
        'loadError': 'Khalad ayaa dhacay markii la heli lahaa sawirrada xogta kaydka',
        'deleteSuccess': 'Sawirka si guul leh ayaa looga tirtirlay kaydka',
        'deleteError': 'Tirtirida sawirka waxay ku guul daraysatay',
        'selectImageSource': 'Dooro Isha Sawirka',
        'takePhoto': 'Qaado Sawir',
        'fromGallery': 'Ka dooro Galariiga',
        'mediaLibrary': 'Maktabadda Warbaahinta',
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
        '0': 'Goob lama helin',
        '1': 'Goob',
        'all': 'Goobaha Ganacsiga',
        'free': 'Xaddiga Dhoofinta Bilaashka ah',
        'tax': 'Heerka Canshuurta',
        'shipping': 'Kharashka Dhoofinta',
        'shopActive': 'Dukaanka Furan',
        'shopInactive': 'Dukaanka Xidhan',
        'shopActiveDescription': 'Markuu xidhan yahay, dukaanka iyo alaabaha waxaa laga qarsadaa macaamiisha.',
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
        '0': 'Astaan lama helin',
        '1': 'Astaan',
        'uname': 'Magaca Isticmaalaha',
        'status': 'Xaalad',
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
        'title': 'Xarunta Maamulka',
        'salesTotal': 'Wadarta Iibka',
        'averageSales': 'Qiimaha Dhexdhexaadka ah ee Dalabka',
        'totalOrders': 'Wadarta Dalabyada',
        'activeProducts': 'Alaabaha Firfircoon',
        'visitors': 'Booqdayaasha',
        'sinceLastMonth': 'Tan iyo bishii hore',
        'noData': '--',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String get create => 'Samee';

  @override
  String get cancel => 'Jooji';

  @override
  String get confirm => 'Xaqiiji';

  @override
  String get save => 'Kaydi';

  @override
  String get update => 'Cusboonaysii';

  @override
  String get featured => 'Muuqda';

  @override
  String get name => 'Magac';

  @override
  String get bizname => 'Magaca Ganacsiga';

  @override
  String get searchHere => 'Halkan ka raadi';

  @override
  String get error => 'Khalad';

  @override
  String get success => 'Guul';

  @override
  String get actions => 'Ficilada';

  @override
  String get date => 'Taariikhda';

  @override
  String get role => 'Door';

  @override
  String get registered => 'Diiwaangelisan';

  @override
  String get fetchDataError => 'Khalad ayaa dhacay markii la heli lahaa xogta!';

  @override
  String get deleteItemError => 'Khalad ayaa dhacay markii la tirtiri lahaa shayga!';

  @override
  String get updateItemError => 'Khalad ayaa dhacay markii la cusboonaysiinayay shayga!';

  @override
  String get createItemError => 'Khalad ayaa dhacay markii la aburi lahaa shayga!';

  @override
  String get deleteItem => 'Tirtir Shayga';

  @override
  String get deleteAsk => 'Ma hubtaa inaad rabtaa inaad tirtirto shaygan?';

  @override
  String get itemDeleted => 'Shayga la tirtiriy';

  @override
  String get deleteSuccess => 'Shayga si guul leh ayaa loo tirtiriy';

  @override
  String get updateSuccess => 'Shayga si guul leh ayaa loo cusboonaysiiyay';

  @override
  String get createSuccess => 'Shayga si guul leh ayaa loo abuuray';

  @override
  String nFrontshop(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'home': 'Guriga',
        'store': 'Dukaanka',
        'wishlist': 'Liiska Rabitaanka',
        'profile': 'Astaamaha',
        'search': 'Raadi',
        'cart': 'Baaskiilka',
        'checkout': 'Lacag bixin',
        'checkoutAmount': 'Lacag Bixin',
        'orders': 'Dalabyadeeyda',
        'productDetails': 'Faahfaahinta Alaabta',
        'reviews': 'Diiwaanada',
        'reviewsAndRatings': 'Diiwaanada & Qiimaynta',
        'brands': 'Calaamadaha',
        'shops': 'Dukaanada',
        'brandsAndShops': 'Calaamadaha iyo Dukaanada',
        'categories': 'Qeybaha',
        'popularCategories': 'Qeybaha Caanka ah',
        'allProducts': 'Dhammaan Alaabaha',
        'featuredProducts': 'Alaabaha Muuqda',
        'popularProducts': 'Alaabaha Caanka ah',
        'specialOffer': 'Qiimo Gaar ah',
        'viewAll': 'Arag Dhammaan',
        'addToCart': 'Ku dar Baaskiilka',
        'buyNow': 'Hadda Iibso',
        'placeOrder': 'Dalbo',
        'orderReview': 'Dib u eegista Dalabka',
        'orderSuccess': 'Guul! Dalabkaagii waa la qaatay',
        'price': 'Qiimaha',
        'stock': 'Kaydi',
        'status': 'Xaalad',
        'inStock': 'Kaydka Jira',
        'outOfStock': 'Kaydka Maran',
        'description': 'Sharaxaad',
        'attributes': 'Astaamaha',
        'variations': 'Isbeddel',
        'colors': 'Midabada',
        'size': 'Cabbirka',
        'quantity': 'Tirada',
        'subtotal': 'Wadarta Yar',
        'total': 'Wadarta Qiimaha',
        'shippingFee': 'Kharashka Dhoofinta',
        'taxFee': 'Kharashka Canshuurta',
        'paymentMethod': 'Habka Lacag Bixinta',
        'billingAddress': 'Cinwaanka Biilka',
        'change': 'Beddel',
        'close': 'Xidh',
        'noDataFound': 'Xog lama helin!',
        'youMightLike': 'Waad jeclaan kartaa',
        'featuredBrands': 'Calaamadaha Muuqda',
        'apply': 'Codsii',
        'clear': 'Naadi',
        'filter': 'Shaandhee',
        'sortBy': 'Kala sooc',
        'priceLowest': 'Qiimaha: Hoose ilaa Sarreeye',
        'priceHighest': 'Qiimaha: Sarreeye ilaa Hoose',
        'newest': 'Ugu Cusub',
        'popular': 'Caanka ah',
        'rating': 'Qiimaynta',
        'ratingAndShare': 'Qiimaynta & La wadaag',
        'share': 'La wadaag',
        'writeReview': 'Qor Diiwaanka',
        'submitReview': 'Gudbi Diiwaanka',
        'rateYourPurchases': 'Qiimee iibsashadaada',
        'ratingsFromVerifiedPurchases': 'Qiimaynta iyo diiwaanada waxay ka yimaadaan dadka iibsaday alaabtan.',
        'noReviewsYet': 'Diiwaano weli lama qorin.',
        'alreadyReviewed': 'Hore ayaad u qortay diiwaanka alaabtan.',
        'replyToReview': 'Jawaab diiwaanka',
        'writeYourReply': 'Jawaabtaada ku qor...',
        'shopRating': 'Qiimaynta Dukaanka',
        'lowStock': 'Kaydi Yar',
        'lowStockWarning': 'Kaliya #n ayaa kaydka ka haray',
        'showMore': 'Tus wax dheeraad ah',
        'showLess': 'Tus wax yar',
        'readMore': 'Wax dheeraad akhri',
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
        'title': 'Astaamaha',
        'accountDetails': 'Faahfaahinta Xisaabta',
        'username': 'Magaca Isticmaalaha',
        'email': 'Emailka',
        'currency': 'Lacagta',
        'language': 'Luqadda',
        'deleteAccount': 'Tirtir Xisaabta',
        'editUsername': 'Wax ka beddel Magaca Isticmaalaha',
        'save': 'Kaydi',
        'usernameEmpty': 'Magaca isticmaalaha ma noqon karo madhan',
        'selectCurrency': 'Dooro Lacagta',
        'selectLanguage': 'Dooro Luqadda',
        'english': 'English',
        'french': 'Français',
        'so': 'Soomaali',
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
        'account': 'Xisaabta',
        'myEasyriz': 'EasyRiz-keeyga',
        'myAddresses': 'Cinwaannadeyda',
        'myAddressesSub': 'Deji cinwaanka geynta',
        'myCart': 'Baaskiilkeyga',
        'myCartSub': 'Maamul alaabaha baaskiilka',
        'myOrders': 'Dalabyadeeyda',
        'myOrdersSub': 'Raac xaalada dalabka iyo taariikhdaada',
        'goToShop': 'Aad dukaankeyga',
        'signIn': 'Gal',
        'signUp': 'Is Diiwaan Gali',
        'logout': 'Ka bax',
        'appVersion': 'Nooca Barnaamijka',
        'build': 'Dhismo',
        'preferences': 'Doorashooyin',
        'biometricSignIn': 'Ku gal xogta jireed',
        'biometricSignInSub': 'Isticmaal faraha ama Face ID si aad u xidho barnaamijka',
        'biometricConfirmEnable': 'Xaqiiji si aad u awoorsato galaanka xogta jireed',
        'biometricUnlock': 'Fur xogta jireed',
        'biometricUnlockPrompt': 'Xogta jireedkaaga isticmaal si aad u furto EasyRiz',
        'biometricFailed': 'Xaqiijinta xogta jireed waxay ku guul daraysatay',
        'signInWithPassword': 'Halkii ku gal erayga sirta ah',
        'welcomeBack': 'Ku soo dhawoow',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String noCurrencyProducts(String currency) {
    return 'Alaab kuma jirto $currency. Lacagtaada ku beddel goobaha astaamaha.';
  }

  @override
  String noCurrencyProductsIn(String context, String currency) {
    return 'Alaab kuma jirto $context ee $currency.';
  }

  @override
  String get selectLanguage => 'Dooro Luqadda';

  @override
  String get language => 'Luqadda';

  @override
  String get homeAppbarTitle => 'Maalin wanaagsan oo iibsasho?';

  @override
  String get homeAppbarSubTitle => 'Daawashada dukaanka waa ammaan';

  @override
  String get searchProducts => 'Raadi alaabaha ...';

  @override
  String get searchBrands => 'Raadi calaamadaha ...';

  @override
  String get checkProductsByShop => 'Hubi alaabaha dukaanka';

  @override
  String get orDivider => 'ama';

  @override
  String get continueWithGoogle => 'Ku sii socod Google';

  @override
  String get noAccount => 'Xisaab ma lihid? ';

  @override
  String get goToAppMenu => 'Liiska Barnaamijka';

  @override
  String get goToAppMenuPrefix => 'Aad ';

  @override
  String get installAppBannerMessage => 'Get the EasyRiz app for a better experience';

  @override
  String get installAppBannerAction => 'Get the app';

  @override
  String get installAppBannerDismiss => 'Dismiss';
}
