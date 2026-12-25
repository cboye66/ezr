// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Xhosa (`xh`).
class AppLocalizationsXh extends AppLocalizations {
  AppLocalizationsXh([String locale = 'xh']) : super(locale);

  @override
  String get helloWorld => 'Molo Mhlaba!';

  @override
  String get amount => 'Inani';

  @override
  String get code404 => 'Siya phi ukusuka apha';

  @override
  String get code404b => 'Sathini ukungena kwisakhiwo esingagqitywanga';

  @override
  String nSideBarItems(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'media': 'Imidiya',
        'categories': 'Iimeko',
        'banners': 'Iibhena',
        'products': 'Iimveliso',
        'orders': 'Iimiyalelo',
        'brands': 'Izikolo',
        'customers': 'Abasebenzisi',
        'settings': 'Useto',
        'profile': 'Iprofayili',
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
        '0': 'Azifumaneki izikolo.',
        '1': 'Isikolo',
        'name': 'Igama leSikolo',
        'create': 'Yenza Isikolo',
        'select1': 'Khetha isikolo',
        'select2': 'Khetha izikolo',
        'new': 'Isikolo Esitsha',
        'update': 'Hlaziya Isikolo',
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
        '0': 'Azifumaneki iibhena.',
        '1': 'Ibhena',
        'name': 'Igama leBhena',
        'title': 'Isihloko seBhena',
        'create': 'Yenza IBhena',
        'select1': 'Khetha ibhena',
        'select2': 'Khetha iibhena',
        'new': 'IBhena Entsha',
        'update': 'Hlaziya IBhena',
        'image': 'Umfanekiso weBhena',
        'url': 'URL eJoliswe kuyo',
        'active': 'Iyasebenza',
        'startDate': 'Umhla wokuQala',
        'endDate': 'Umhla wokuGqiba',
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
        '0': 'Azifumaneki iimeko.',
        '1': 'Imeko',
        'name': 'Igama leMeko',
        'create': 'Yenza IMeko',
        'select1': 'Khetha imeko',
        'select2': 'Khetha iimeko',
        'new': 'IMeko Entsha',
        'update': 'Hlaziya IMeko',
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
        '0': 'Azifumaneki imiyalelo.',
        '1': 'Umyalelo',
        'number': 'Inombolo yoMyalelo',
        'create': 'Yenza UMyalelo',
        'select1': 'Khetha umyalelo',
        'select2': 'Khetha imiyalelo',
        'new': 'UMyalelo Omtsha',
        'update': 'Hlaziya UMyalelo',
        'orderStatus': 'Imeko yoMyalelo',
        'orderDate': 'Umhla woMyalelo',
        'orderTotal': 'Isamba soMyalelo',
        'customer': 'Umthengi',
        'items': 'Izinto',
        'pending': 'Ilindile',
        'processing': 'Iyenziwa',
        'shipped': 'Ithunyelwe',
        'delivered': 'Inikwe',
        'cancelled': 'Iyekiwe',
        'statusColumn': 'Imeko',
        'ordersColumn': 'Imiyalelo',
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
        '0': 'Azifumaneki abathengi.',
        '1': 'Umthengi',
        'name': 'Igama loMthengi',
        'email': 'I-imeyile',
        'phone': 'Ifoni',
        'address': 'Idilesi',
        'create': 'Yenza UMthengi',
        'select1': 'Khetha umthengi',
        'select2': 'Khetha abathengi',
        'new': 'UMthengi Omtsha',
        'update': 'Hlaziya UMthengi',
        'details': 'Iinkcukacha zoMthengi',
        'contact': 'Iinkcukacha zoKuqhagamshelana',
        'shipping': 'Idilesi yokuThunyelwa',
        'billing': 'Idilesi yokuHlawulwa',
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
        '0': 'Azifumaneki iimveliso.',
        '1': 'Imveliso',
        'name': 'Igama leMveliso',
        'title': 'Isihloko seMveliso',
        'description': 'Inkcazelo',
        'price': 'Ixabiso',
        'salePrice': 'Ixabiso lokuThengisa',
        'stock': 'Istokhwe',
        'sku': 'SKU',
        'create': 'Yenza IMveliso',
        'select1': 'Khetha imveliso',
        'select2': 'Khetha iimveliso',
        'new': 'IMveliso Entsha',
        'update': 'Hlaziya IMveliso',
        'edit': 'Hlela IMveliso',
        'image': 'Umfanekiso weMveliso',
        'images': 'Imifanekiso yeMveliso',
        'thumbnail': 'Umfanekiso omncinci',
        'brand': 'Isikolo',
        'category': 'Imeko',
        'categories': 'Iimeko',
        'variations': 'Iinguqu',
        'attributes': 'Iimpawu',
        'creating': 'Iyenziwa IMveliso',
        'congratulations': 'Amablesings',
        'goToProducts': 'Yiya kwiimveliso',
        'removeVariations': 'Susa Iinguqu',
        'generateVariations': 'Yenza Iinguqu',
        'generateVariationsMessage': 'Xa iinguqu seziyenziwe, awunakongeza iimpawu ezingaphezulu. Ukuze wongeze iimpawu ezingaphezulu, kufuneka ucime nayiphi na yezimpawu.',
        'generate': 'Yenza',
        'thumbnailImage': 'Umfanekiso omncinci',
        'additionalImages': 'Imifanekiso eyongezelelweyo',
        'sold': 'Ithengisiwe',
        'productDate': 'Umhla',
        'actions': 'Izenzo',
        'stockPricing': 'Istokhwe neMilinganiselo',
        'allImages': 'Yonke Imifanekiso yeMveliso',
        'basicInformation': 'Ulwazi oluyiSiseko',
        'productTitle': 'Isihloko seMveliso',
        'productDescription': 'Inkcazelo yeMveliso',
        'addProductDescription': 'Yongeza inkcazelo yakho yeMveliso apha...',
        'productThumbnail': 'Umfanekiso omncinci weMveliso',
        'addThumbnail': 'Yongeza umfanekiso omncinci',
        'updateThumbnail': 'Hlaziya umfanekiso omncinci',
        'productType': 'Uhlobo lweMveliso',
        'single': 'Enye',
        'variable': 'Eguquguqukayo',
        'selectCategories': 'Khetha Iimeko',
        'productVariations': 'Iinguqu zeMveliso',
        'noVariations': 'Azikho iinguqu ezongezelelweyo kule mveliso',
        'visibility': 'Ukubonakala',
        'discard': 'Lahla',
        'saveChanges': 'Gcina Utshintsho',
        'selectBrand': 'Nceda ukhethe isikolo sale mveliso',
        'selectThumbnail': 'Nceda wongeze umfanekiso omncinci wale mveliso',
        'variationDataError': 'Nceda ujononge idatha yakho yenguqu — amanye amasimi awasemthethweni',
        'variationRowError': 'Inguqu #n inedata engelamtheko okanye engekhoyo',
        'productDataAndVariations': 'Idatha yeMveliso, Iimpawu neInguqu',
        'productCategories': 'Iimeko zeMveliso',
        'uploadingProduct': 'Hlala uxolele, imveliso yakho iyalayishwa…',
        'updatingProduct': 'Hlala uxolele, imveliso yakho iyahlaziywa…',
        'productCreated': 'Imveliso yakho iyenziwe!',
        'productUpdated': 'Imveliso yakho ihlaziyiwe!',
        'unsavedAttributeWarning': 'Unempawu engagciniweyo. Nceda ucofe uYongeze okanye ucociselele intsimi ngaphambi kokufaka.',
        'selectCategory': 'Nceda ukhethe ubuncinane imeko enye yale mveliso',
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
        '0': 'Ayifumaneki imidiya.',
        '1': 'Imidiya',
        'upload': 'Layisha Imidiya',
        'selectMedia': 'Khetha Imidiya',
        'folder': 'Ifolda',
        'file': 'Ifayile',
        'image': 'Umfanekiso',
        'video': 'Ividiyo',
        'document': 'Uxwebhu',
        'selectImages': 'Khetha Imifanekiso',
        'uploadImages': 'Layisha Imifanekiso',
        'selectFolder': 'Khetha IFolda',
        'selectFolderMessage': 'Nceda ukhethe ifolda yokulayisha imifanekiso',
        'uploadConfirm': 'Uqinisekile ukuba ufuna ukulayisha yonke imifanekiso?',
        'uploading': 'Ilayisha Imifanekiso',
        'uploadingMessage': 'Hlala uxolele, imifanekiso yakho ilayishwa...',
        'deleteConfirm': 'Uqinisekile ukuba ufuna ukucima lo mfanekiso?',
        'uploadError': 'Kuye kwabakho into engalunganga nge layisho yakho yemifanekiso',
        'dragDrop': 'Tsala uze Uwisele Imifanekiso apha',
        'addImages': 'Yongeza Imifanekiso',
        'loadError': 'Impazamo ekufumaneni imifanekiso kwisizinda sedatha',
        'deleteSuccess': 'Umfanekiso ucitshiwe ngempumelelo kwisipahla',
        'deleteError': 'Ukucima umfanekiso kusilele',
        'selectImageSource': 'Khetha Umthombo woMfanekiso',
        'takePhoto': 'Thatha Ifoto',
        'fromGallery': 'Khetha kwiGaleriya',
        'mediaLibrary': 'Ilayibrari yemidiya',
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
        '0': 'Azifumaneki useto',
        '1': 'Useto',
        'all': 'Useto lweshishini',
        'free': 'Umda wokuThunyelwa kwaSimahla',
        'tax': 'Iphesenti lentlawulo',
        'shipping': 'Iindleko zokuThunyelwa',
        'shopActive': 'Ivenkile Iyasebenza',
        'shopInactive': 'Ivenkile Ayisebezi',
        'shopActiveDescription': 'Xa ingasebezi, ivenkile nezimveliso azibonakali kubathengi.',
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
        '0': 'Ayifumaneki iprofayili',
        '1': 'Iprofayili',
        'uname': 'Igama lomsebenzisi',
        'status': 'Imeko',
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
        'title': 'Ibhodi yoLawulo',
        'salesTotal': 'Isamba sokuThengisa',
        'averageSales': 'Ixabiso eliPhakathi loMmiselo',
        'totalOrders': 'Yonke Imiyalelo',
        'activeProducts': 'Iimveliso ezisebenzayo',
        'visitors': 'Abavakashi',
        'sinceLastMonth': 'Ukusukela kwiNyanga edlulileyo',
        'noData': '--',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String get create => 'Yenza';

  @override
  String get cancel => 'Rhoxisa';

  @override
  String get confirm => 'Qinisekisa';

  @override
  String get save => 'Gcina';

  @override
  String get update => 'Hlaziya';

  @override
  String get featured => 'Ekhethekileyo';

  @override
  String get name => 'Igama';

  @override
  String get bizname => 'Igama leshishini';

  @override
  String get searchHere => 'Khangela apha';

  @override
  String get error => 'Impazamo';

  @override
  String get success => 'Impumelelo';

  @override
  String get actions => 'Izenzo';

  @override
  String get date => 'Umhla';

  @override
  String get role => 'Indima';

  @override
  String get registered => 'Kubhaliswe';

  @override
  String get fetchDataError => 'Kuye kwabakho impazamo ngo kufumana idatha!';

  @override
  String get deleteItemError => 'Kuye kwabakho impazamo ngo kucima into!';

  @override
  String get updateItemError => 'Kuye kwabakho impazamo ngo kuhlaziya into!';

  @override
  String get createItemError => 'Kuye kwabakho impazamo ngo kuyenza into!';

  @override
  String get deleteItem => 'Cima Into';

  @override
  String get deleteAsk => 'Uqinisekile ukuba ufuna ukucima le nto?';

  @override
  String get itemDeleted => 'Into icityiwe';

  @override
  String get deleteSuccess => 'Into icityiwe ngempumelelo';

  @override
  String get updateSuccess => 'Into ihlaziywe ngempumelelo';

  @override
  String get createSuccess => 'Into iyenziwe ngempumelelo';

  @override
  String nFrontshop(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'home': 'Ekhaya',
        'store': 'Ivenkile',
        'wishlist': 'Uluhlu lwezinto ezifunwayo',
        'profile': 'Iprofayili',
        'search': 'Khangela',
        'cart': 'Ingqekembe',
        'checkout': 'Hlawula',
        'checkoutAmount': 'Hlawula',
        'orders': 'Imiyalelo Yam',
        'productDetails': 'Iinkcukacha zeMveliso',
        'reviews': 'Izimvo',
        'reviewsAndRatings': 'Izimvo neziGinyo',
        'brands': 'Izikolo',
        'shops': 'Iivenkile',
        'brandsAndShops': 'Izikolo neevenkile',
        'categories': 'Iimeko',
        'popularCategories': 'Iimeko eziDumileyo',
        'allProducts': 'Yonke iimveliso',
        'featuredProducts': 'Iimveliso eziKhethekileyo',
        'popularProducts': 'Iimveliso eziDumileyo',
        'specialOffer': 'Umnikelo oKhethekileyo',
        'viewAll': 'Jonga Zonke',
        'addToCart': 'Yongeza kwiNgqekembe',
        'buyNow': 'Thenga Ngoku',
        'placeOrder': 'Beka uMmiselo',
        'orderReview': 'Uphengululo loMmiselo',
        'orderSuccess': 'Impumelelo! Umyalelo wakho ufakiwe',
        'price': 'Ixabiso',
        'stock': 'Istokhwe',
        'status': 'Imeko',
        'inStock': 'Istokhwe',
        'outOfStock': 'Ayikho kwiStokhwe',
        'description': 'Inkcazelo',
        'attributes': 'Iimpawu',
        'variations': 'Inguqu',
        'colors': 'Imibala',
        'size': 'Ubungakanani',
        'quantity': 'Inani',
        'subtotal': 'Isamba esiPhantsi',
        'total': 'Ixabiso lesiXako',
        'shippingFee': 'Imali yokuThunyelwa',
        'taxFee': 'Imali yentlawulo',
        'paymentMethod': 'Indlela yokuHlawula',
        'billingAddress': 'Idilesi yokuHlawulwa',
        'change': 'Guqula',
        'close': 'Vala',
        'noDataFound': 'Ayifumaneki idatha!',
        'youMightLike': 'Mhlawumbi ungazithanda',
        'featuredBrands': 'Izikolo eziKhethekileyo',
        'apply': 'Faka',
        'clear': 'Cocisa',
        'filter': 'Sefa',
        'sortBy': 'Hlela ngo',
        'priceLowest': 'Ixabiso: Eliphantsi ukuya eliphezulu',
        'priceHighest': 'Ixabiso: Eliphezulu ukuya eliphantsi',
        'newest': 'Entsha kakhulu',
        'popular': 'Idumile',
        'rating': 'Iziginyo',
        'ratingAndShare': 'Iziginyo neAbiselwano',
        'share': 'Yabelana',
        'writeReview': 'Bhala Uphengululo',
        'submitReview': 'Faka Uphengululo',
        'rateYourPurchases': 'Ginqa izinto ozithengileyo',
        'ratingsFromVerifiedPurchases': 'Iziginyo nezimvo zivela kubantu abathenge le mveliso.',
        'noReviewsYet': 'Azikho izimvo nakunye.',
        'alreadyReviewed': 'Sewuphengulule le mveliso.',
        'replyToReview': 'Phendula uphengululo',
        'writeYourReply': 'Bhala impendulo yakho...',
        'shopRating': 'Iziginyo zeVenkile',
        'lowStock': 'Istokhwe esiphantsi',
        'lowStockWarning': 'Kushiyeke #n kwistokhwe',
        'showMore': 'Bonisa ngaphezulu',
        'showLess': 'Bonisa ngaphantsi',
        'readMore': 'Funda ngaphezulu',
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
        'title': 'Iprofayili',
        'accountDetails': 'Iinkcukacha zeAkhawunti',
        'username': 'Igama lomsebenzisi',
        'email': 'I-imeyile',
        'currency': 'Imali',
        'language': 'Ulwimi',
        'deleteAccount': 'Cima iAkhawunti',
        'editUsername': 'Hlela Igama lomsebenzisi',
        'save': 'Gcina',
        'usernameEmpty': 'Igama lomsebenzisi alinakuba ngenanto',
        'selectCurrency': 'Khetha Imali',
        'selectLanguage': 'Khetha Ulwimi',
        'english': 'English',
        'french': 'Français',
        'xh': 'isiXhosa',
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
        'account': 'IAkhawunti',
        'myEasyriz': 'I-Easyriz Yam',
        'myAddresses': 'Iidilesi Zam',
        'myAddressesSub': 'Seta idilesi yentungo',
        'myCart': 'Ingqekembe Yam',
        'myCartSub': 'Lawula izinto kwingqekembe',
        'myOrders': 'Imiyalelo Yam',
        'myOrdersSub': 'Landelela imeko yomyalelo wakho nemvelaphi',
        'goToShop': 'Yiya kwivenkile yam',
        'signIn': 'Ngena',
        'signUp': 'Bhalisa',
        'logout': 'Phuma',
        'appVersion': 'Inguqulelo ye-App',
        'build': 'Yakhiwe',
        'preferences': 'Izinto ezifunwayo',
        'biometricSignIn': 'Ngena nge-biometric',
        'biometricSignInSub': 'Sebenzisa isigxina okanye uBuqu be-Face ID ukuvula usetyenziso',
        'biometricConfirmEnable': 'Qinisekisa ukuvula ukungena nge-biometric',
        'biometricUnlock': 'Vula nge-biometric',
        'biometricUnlockPrompt': 'Sebenzisa i-biometric yakho ukuvula i-EasyRiz',
        'biometricFailed': 'Ukungena nge-biometric kusilele',
        'signInWithPassword': 'Ngena ngegama lokugqitha endaweni',
        'welcomeBack': 'Wamkelekile',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String noCurrencyProducts(String currency) {
    return 'Azikho iimveliso kwi-$currency. Guqula imali yakho kwizicwangciso ze-profayili.';
  }

  @override
  String noCurrencyProductsIn(String context, String currency) {
    return 'Azikho iimveliso kwi-$context kwi-$currency.';
  }

  @override
  String get selectLanguage => 'Khetha Ulwimi';

  @override
  String get language => 'Ulwimi';

  @override
  String get homeAppbarTitle => 'Lolona suku luhle lokutshopa?';

  @override
  String get homeAppbarSubTitle => 'Ukujonga ifestile akukonzakali';

  @override
  String get searchProducts => 'Khangela iimveliso ...';

  @override
  String get searchBrands => 'Khangela izikolo ...';

  @override
  String get checkProductsByShop => 'Jonga iimveliso ngokwevenkile';

  @override
  String get orDivider => 'okanye';

  @override
  String get continueWithGoogle => 'Qhubeka ne-Google';

  @override
  String get noAccount => 'Awunayo iakhawunti? ';

  @override
  String get goToAppMenu => 'Menu ye-App';

  @override
  String get goToAppMenuPrefix => 'Yiya ku ';

  @override
  String get installAppBannerMessage => 'Get the EasyRiz app for a better experience';

  @override
  String get installAppBannerAction => 'Get the app';

  @override
  String get installAppBannerDismiss => 'Dismiss';
}
