// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Shona (`sn`).
class AppLocalizationsSn extends AppLocalizations {
  AppLocalizationsSn([String locale = 'sn']) : super(locale);

  @override
  String get helloWorld => 'Mhoro Nyika!';

  @override
  String get amount => 'Huwandu';

  @override
  String get code404 => 'Tinoenda kupi kubva pano';

  @override
  String get code404b => 'Takupinda sei muvakidzwa isina kupedzwa';

  @override
  String nSideBarItems(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'media': 'Midhiya',
        'categories': 'Zvikamu',
        'banners': 'Mabhena',
        'products': 'Zvigadzirwa',
        'orders': 'Mirairo',
        'brands': 'Mazita eMaketsi',
        'customers': 'Vashandisi',
        'settings': 'Zvigadziriso',
        'profile': 'Pfupiso',
        'logout': 'Buda',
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
        '0': 'Hapana mazita emaketsi akawanikwa.',
        '1': 'Zita reMaketsi',
        'name': 'Zita reMaketsi',
        'create': 'Gadzira Zita reMaketsi',
        'select1': 'Sarudza zita remaketsi',
        'select2': 'Sarudza mazita emaketsi',
        'new': 'Zita Remaketsi Idzva',
        'update': 'Shandura Zita reMaketsi',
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
        '0': 'Hapana mabhena akawanikwa.',
        '1': 'Bhena',
        'name': 'Zita reBhena',
        'title': 'Musoro weBhena',
        'create': 'Gadzira Bhena',
        'select1': 'Sarudza bhena',
        'select2': 'Sarudza mabhena',
        'new': 'Bhena Idzva',
        'update': 'Shandura Bhena',
        'image': 'Mufananidzo weBhena',
        'url': 'URL Yezvinangwa',
        'active': 'Inoshanda',
        'startDate': 'Zuva Rekutanga',
        'endDate': 'Zuva Rekupera',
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
        '0': 'Hapana zvikamu zvakawanikwa.',
        '1': 'Chikamu',
        'name': 'Zita reChikamu',
        'create': 'Gadzira Chikamu',
        'select1': 'Sarudza chikamu',
        'select2': 'Sarudza zvikamu',
        'new': 'Chikamu Chitsva',
        'update': 'Shandura Chikamu',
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
        '0': 'Hapana mirairo yakawanikwa.',
        '1': 'Rairo',
        'number': 'Nhamba yeRairo',
        'create': 'Gadzira Rairo',
        'select1': 'Sarudza rairo',
        'select2': 'Sarudza mirairo',
        'new': 'Rairo Idzva',
        'update': 'Shandura Rairo',
        'orderStatus': 'Mamiriro eRairo',
        'orderDate': 'Zuva reRairo',
        'orderTotal': 'Zvose zveRairo',
        'customer': 'Mutengi',
        'items': 'Zvinhu',
        'pending': 'Yakamirira',
        'processing': 'Ichigadziriswa',
        'shipped': 'Yatumwa',
        'delivered': 'Yasvika',
        'cancelled': 'Yakanzwiswa',
        'statusColumn': 'Mamiriro',
        'ordersColumn': 'Mirairo',
        'totalsColumn': 'Zvose',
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
        '0': 'Hapana vatengi vakawanikwa.',
        '1': 'Mutengi',
        'name': 'Zita reMutengi',
        'email': 'Imero',
        'phone': 'Foni',
        'address': 'Kero',
        'create': 'Gadzira Mutengi',
        'select1': 'Sarudza mutengi',
        'select2': 'Sarudza vatengi',
        'new': 'Mutengi Mutsva',
        'update': 'Shandura Mutengi',
        'details': 'Rondedzero yeMutengi',
        'contact': 'Rondedzero Yekubata',
        'shipping': 'Kero Yekutumira',
        'billing': 'Kero Yekubhadhara',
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
        '0': 'Hapana zvigadzirwa zvakawanikwa.',
        '1': 'Chigadzirwa',
        'name': 'Zita reChigadzirwa',
        'title': 'Musoro weChigadzirwa',
        'description': 'Tsanangudzo',
        'price': 'Mutengo',
        'salePrice': 'Mutengo weKutengesa',
        'stock': 'Stoki',
        'sku': 'SKU',
        'create': 'Gadzira Chigadzirwa',
        'select1': 'Sarudza chigadzirwa',
        'select2': 'Sarudza zvigadzirwa',
        'new': 'Chigadzirwa Chitsva',
        'update': 'Shandura Chigadzirwa',
        'edit': 'Gadzirisa Chigadzirwa',
        'image': 'Mufananidzo weChigadzirwa',
        'images': 'Mifananidzo yeChigadzirwa',
        'thumbnail': 'Mufananidzo Muduku',
        'brand': 'Zita reMaketsi',
        'category': 'Chikamu',
        'categories': 'Zvikamu',
        'variations': 'Shanduko',
        'attributes': 'Hunhu',
        'creating': 'Kugadzira Chigadzirwa',
        'congratulations': 'Makorokoto',
        'goToProducts': 'Enda kuZvigadzirwa',
        'removeVariations': 'Bvisa Shanduko',
        'generateVariations': 'Gadzira Shanduko',
        'generateVariationsMessage': 'Shanduko dzikagadzirwa, haugoni kuwedzera hunhu huzhinji. Kuti uwedzere hunhu, unofanira kudzima chimwe chehunhu.',
        'generate': 'Gadzira',
        'thumbnailImage': 'Mufananidzo Muduku',
        'additionalImages': 'Mifananidzo Yekuwedzera',
        'sold': 'Yakatengeswa',
        'productDate': 'Zuva',
        'actions': 'Zviito',
        'stockPricing': 'Stoki & Mutengo',
        'allImages': 'Mifananidzo Yose yeChigadzirwa',
        'basicInformation': 'Rondedzero Yekutanga',
        'productTitle': 'Musoro weChigadzirwa',
        'productDescription': 'Tsanangudzo yeChigadzirwa',
        'addProductDescription': 'Wedzera Tsanangudzo yeChigadzirwa pano...',
        'productThumbnail': 'Mufananidzo Muduku weChigadzirwa',
        'addThumbnail': 'Wedzera Mufananidzo Muduku',
        'updateThumbnail': 'Shandura Mufananidzo Muduku',
        'productType': 'Mhando yeChigadzirwa',
        'single': 'Chimwe',
        'variable': 'Chinochinja',
        'selectCategories': 'Sarudza Zvikamu',
        'productVariations': 'Shanduko dzeChigadzirwa',
        'noVariations': 'Hapana shanduko dzakawedzerwa kuchigadzirwa ichi',
        'visibility': 'Kuonekwa',
        'discard': 'Dzorera',
        'saveChanges': 'Chengetedza Shanduko',
        'selectBrand': 'Ndapota sarudza zita remaketsi rechigadzirwa ichi',
        'selectThumbnail': 'Ndapota wedzera mufananidzo muduku wechigadzirwa ichi',
        'variationDataError': 'Ndapota tarisa data yako yeshanduko — mamwe mabasa haana kunaka',
        'variationRowError': 'Shanduko #n ine data yakaipa kana isipo',
        'productDataAndVariations': 'Data yeChigadzirwa, Hunhu uye Shanduko',
        'productCategories': 'Zvikamu zveChigadzirwa',
        'uploadingProduct': 'Mirira, chigadzirwa chako chiri kudhaurodwa…',
        'updatingProduct': 'Mirira, chigadzirwa chako chiri kushandurwa…',
        'productCreated': 'Chigadzirwa chako chakagadzirwa!',
        'productUpdated': 'Chigadzirwa chako chashandurwa!',
        'unsavedAttributeWarning': 'Une mavara ehunhu asina kuchengetedzwa. Ndapota dzvanya Wedzera kana ucheze munda usati waisa.',
        'selectCategory': 'Ndapota sarudza chikamu chimwe kana kupfuura chechigadzirwa ichi',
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
        '0': 'Hapana midhiya yakawanikwa.',
        '1': 'Midhiya',
        'upload': 'Dhaurodza Midhiya',
        'selectMedia': 'Sarudza Midhiya',
        'folder': 'Folda',
        'file': 'Fairu',
        'image': 'Mufananidzo',
        'video': 'Vhidhiyo',
        'document': 'Gwaro',
        'selectImages': 'Sarudza Mifananidzo',
        'uploadImages': 'Dhaurodza Mifananidzo',
        'selectFolder': 'Sarudza Folda',
        'selectFolderMessage': 'Ndapota sarudza folda yekudhaurodza mifananidzo',
        'uploadConfirm': 'Une chokwadi chekudhaurodza mifananidzo yose?',
        'uploading': 'Kudhaurodza Mifananidzo',
        'uploadingMessage': 'Mirira, mifananidzo yako iri kudhaurodwa...',
        'deleteConfirm': 'Une chokwadi chekudzima mufananidzo uyu?',
        'uploadError': 'Chimwe chinhu chakanganisika panguva yekudhaurodza mifananidzo yako',
        'dragDrop': 'Dhiraga uye Dhiropa Mifananidzo pano',
        'addImages': 'Wedzera Mifananidzo',
        'loadError': 'Kukanganisa pakutora mifananidzo kubva mudhibhesi',
        'deleteSuccess': 'Mufananidzo wadzimiwa zvakabudirira pakuchengetedza',
        'deleteError': 'Kudzima mufananidzo kwakanganisika',
        'selectImageSource': 'Sarudza Nzvimbo yeMufananidzo',
        'takePhoto': 'Tora Mufananidzo',
        'fromGallery': 'Sarudza kubva muGarari',
        'mediaLibrary': 'Raibhurari yeMidhiya',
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
        '0': 'Hapana zvigadziriso zvakawanikwa',
        '1': 'Chigadziriso',
        'all': 'Zvigadziriso zveBhizinesi',
        'free': 'Muringo weKutumira Mahara',
        'tax': 'Muringo weMutero',
        'shipping': 'Mutengo wekuTumira',
        'shopActive': 'Chitoro Chinoshanda',
        'shopInactive': 'Chitoro Hachishande',
        'shopActiveDescription': 'Kana hachishande, chitoro nezvigadzirwa zvakavanda kuvatengi.',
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
        '0': 'Hapana pfupiso yakawanikwa',
        '1': 'Pfupiso',
        'uname': 'Zita Reshandisi',
        'status': 'Mamiriro',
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
        'title': 'Dhibhodi',
        'salesTotal': 'Zvose zveTengo',
        'averageSales': 'Mutengo Wepakati weRairo',
        'totalOrders': 'Mirairo Yose',
        'activeProducts': 'Zvigadzirwa Zvinoshanda',
        'visitors': 'Vashanyiri',
        'sinceLastMonth': 'Kubva kumwedzi wapfuura',
        'noData': '--',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String get create => 'Gadzira';

  @override
  String get cancel => 'Kanzura';

  @override
  String get confirm => 'Simbisa';

  @override
  String get save => 'Chengetedza';

  @override
  String get update => 'Shandura';

  @override
  String get featured => 'Yakasikirwa';

  @override
  String get name => 'Zita';

  @override
  String get bizname => 'Zita reBhizinesi';

  @override
  String get searchHere => 'Tsvaga pano';

  @override
  String get error => 'Kukanganisa';

  @override
  String get success => 'Kubudirira';

  @override
  String get actions => 'Zviito';

  @override
  String get date => 'Zuva';

  @override
  String get role => 'Basa';

  @override
  String get registered => 'Yakanyorwa';

  @override
  String get fetchDataError => 'Kukanganisa kwakaitika panguva yekutora data!';

  @override
  String get deleteItemError => 'Kukanganisa kwakaitika panguva yekudzima chinhu!';

  @override
  String get updateItemError => 'Kukanganisa kwakaitika panguva yekushandura chinhu!';

  @override
  String get createItemError => 'Kukanganisa kwakaitika panguva yekugadzira chinhu!';

  @override
  String get deleteItem => 'Dzima Chinhu';

  @override
  String get deleteAsk => 'Une chokwadi chekudzima chinhu ichi?';

  @override
  String get itemDeleted => 'Chinhu chadzimiwa';

  @override
  String get deleteSuccess => 'Chinhu chadzimiwa zvakabudirira';

  @override
  String get updateSuccess => 'Chinhu chashandurwa zvakabudirira';

  @override
  String get createSuccess => 'Chinhu chakagadzirwa zvakabudirira';

  @override
  String nFrontshop(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'home': 'Kumba',
        'store': 'Chitoro',
        'wishlist': 'Zvaunoda',
        'profile': 'Pfupiso',
        'search': 'Tsvaga',
        'cart': 'Ngoro',
        'checkout': 'Bhadhara',
        'checkoutAmount': 'Bhadhara',
        'orders': 'Mirairo Yangu',
        'productDetails': 'Rondedzero yeChigadzirwa',
        'reviews': 'Maonero',
        'reviewsAndRatings': 'Maonero & Mawaro',
        'brands': 'Mazita eMaketsi',
        'shops': 'Zvitoro',
        'brandsAndShops': 'Mazita eMaketsi neZvitoro',
        'categories': 'Zvikamu',
        'popularCategories': 'Zvikamu Zvakakurumbira',
        'allProducts': 'Zvigadzirwa Zvose',
        'featuredProducts': 'Zvigadzirwa Zvakasikirwa',
        'popularProducts': 'Zvigadzirwa Zvakakurumbira',
        'specialOffer': 'Mhemberero Yakasikirwa',
        'viewAll': 'Ona Zvose',
        'addToCart': 'Wedzera kuNgoro',
        'buyNow': 'Tenga Iye Zvino',
        'placeOrder': 'Isa Rairo',
        'orderReview': 'Ongororo yeRairo',
        'orderSuccess': 'Kubudirira! Rairo yako yakaiswa',
        'price': 'Mutengo',
        'stock': 'Stoki',
        'status': 'Mamiriro',
        'inStock': 'Iri muStoki',
        'outOfStock': 'Hapana muStoki',
        'description': 'Tsanangudzo',
        'attributes': 'Hunhu',
        'variations': 'Shanduko',
        'colors': 'Mavara',
        'size': 'Saizi',
        'quantity': 'Huwandu',
        'subtotal': 'Zvizhinji',
        'total': 'Mutengo Wose',
        'shippingFee': 'Muripo wekuTumira',
        'taxFee': 'Muripo weMutero',
        'paymentMethod': 'Nzira Yekubhadhara',
        'billingAddress': 'Kero Yekubhadhara',
        'change': 'Chinja',
        'close': 'Vhara',
        'noDataFound': 'Hapana data yakawanikwa!',
        'youMightLike': 'Ungazvida',
        'featuredBrands': 'Mazita eMaketsi Akasikirwa',
        'apply': 'Shandisa',
        'clear': 'Dzima',
        'filter': 'Sarudza',
        'sortBy': 'Ronga Nenzira',
        'priceLowest': 'Mutengo: Wakaderera kuenda Wakakwira',
        'priceHighest': 'Mutengo: Wakakwira kuenda Wakaderera',
        'newest': 'Itsva Kupinda',
        'popular': 'Yakakurumbira',
        'rating': 'Mawaro',
        'ratingAndShare': 'Mawaro & Govera',
        'share': 'Govera',
        'writeReview': 'Nyora Maonero',
        'submitReview': 'Tumira Maonero',
        'rateYourPurchases': 'Wara zvawakatenga',
        'ratingsFromVerifiedPurchases': 'Mawaro nemaonero anobva kune vanhu vakatenga chigadzirwa ichi.',
        'noReviewsYet': 'Hapana maonero achiri.',
        'alreadyReviewed': 'Wakatorwa maonero echigadzirwa ichi.',
        'replyToReview': 'Pindura maonero',
        'writeYourReply': 'Nyora mhinduro yako...',
        'shopRating': 'Mawaro eChitoro',
        'lowStock': 'Stoki shoma',
        'lowStockWarning': '#n chete yasara muStoki',
        'showMore': 'Ratidza zvimwe',
        'showLess': 'Ratidza zvishoma',
        'readMore': 'Verenga zvimwe',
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
        'title': 'Pfupiso',
        'accountDetails': 'Rondedzero yeAkaundi',
        'username': 'Zita Reshandisi',
        'email': 'Imero',
        'currency': 'Mari',
        'language': 'Mutauro',
        'deleteAccount': 'Dzima Akaundi',
        'editUsername': 'Gadzirisa Zita Reshandisi',
        'save': 'Chengetedza',
        'usernameEmpty': 'Zita reshandisi harigoni kuva risina chinhu',
        'selectCurrency': 'Sarudza Mari',
        'selectLanguage': 'Sarudza Mutauro',
        'english': 'English',
        'french': 'Français',
        'sn': 'chiShona',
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
        'account': 'Akaundi',
        'myEasyriz': 'EasyRiz Yangu',
        'myAddresses': 'Kero Dzangu',
        'myAddressesSub': 'Seta kero yekuendesa',
        'myCart': 'Ngoro Yangu',
        'myCartSub': 'Gadzirisa zvinhu mungoro',
        'myOrders': 'Mirairo Yangu',
        'myOrdersSub': 'Teverera mamiriro emirairo yako nehistori',
        'goToShop': 'Enda kuchitoro changu',
        'signIn': 'Pinda',
        'signUp': 'Nyora',
        'logout': 'Buda',
        'appVersion': 'Vhezheni yeApp',
        'build': 'Vaka',
        'preferences': 'Zvinodiwa',
        'biometricSignIn': 'Pinda nebiometrics',
        'biometricSignInSub': 'Shandisa chuvhu kana Face ID kuvhura app',
        'biometricConfirmEnable': 'Simbisa kugonesa kupinda kwebiometric',
        'biometricUnlock': 'Vhura nebiometric',
        'biometricUnlockPrompt': 'Shandisa biometric yako kuvhura EasyRiz',
        'biometricFailed': 'Kuongororwa kwebiometric kwakanganisika',
        'signInWithPassword': 'Pinda nenyambwe pachinzvimbo',
        'welcomeBack': 'Tinofarira kukuona zvakare',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String noCurrencyProducts(String currency) {
    return 'Hapana zvigadzirwa zviripo mu$currency. Chinja mari yako muzvigadziriso zvepfupiso.';
  }

  @override
  String noCurrencyProductsIn(String context, String currency) {
    return 'Hapana zvigadzirwa mu$context mu$currency.';
  }

  @override
  String get selectLanguage => 'Sarudza Mutauro';

  @override
  String get language => 'Mutauro';

  @override
  String get homeAppbarTitle => 'Zuva rakanaka rekutenga?';

  @override
  String get homeAppbarSubTitle => 'Kutarisa michero haisiyo chakaipa';

  @override
  String get searchProducts => 'Tsvaga zvigadzirwa ...';

  @override
  String get searchBrands => 'Tsvaga mazita emaketsi ...';

  @override
  String get checkProductsByShop => 'Tarisa zvigadzirwa nechitoro';

  @override
  String get orDivider => 'kana';

  @override
  String get continueWithGoogle => 'Ramba neGoogle';

  @override
  String get noAccount => 'Hauna akaundi? ';

  @override
  String get goToAppMenu => 'Menyu yeApp';

  @override
  String get goToAppMenuPrefix => 'Enda ku';

  @override
  String get installAppBannerMessage => 'Get the EasyRiz app for a better experience';

  @override
  String get installAppBannerAction => 'Get the app';

  @override
  String get installAppBannerDismiss => 'Dismiss';
}
