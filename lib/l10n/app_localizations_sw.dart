// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swahili (`sw`).
class AppLocalizationsSw extends AppLocalizations {
  AppLocalizationsSw([String locale = 'sw']) : super(locale);

  @override
  String get helloWorld => 'Habari Dunia!';

  @override
  String get amount => 'Kiasi';

  @override
  String get code404 => 'Tunaenda wapi kutoka hapa';

  @override
  String get code404b => 'Tuliingiaje kwenye jengo lisilokamilika';

  @override
  String nSideBarItems(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'media': 'Midia',
        'categories': 'Kategoria',
        'banners': 'Mabango',
        'products': 'Bidhaa',
        'orders': 'Maagizo',
        'brands': 'Alama',
        'customers': 'Watumiaji',
        'settings': 'Mipangilio',
        'profile': 'Wasifu',
        'logout': 'Toka',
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
        '0': 'Hakuna alama zilizopatikana.',
        '1': 'Alama',
        'name': 'Jina la Alama',
        'create': 'Unda Alama',
        'select1': 'Chagua alama',
        'select2': 'Chagua alama',
        'new': 'Alama Mpya',
        'update': 'Sasisha Alama',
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
        '0': 'Hakuna mabango yaliyopatikana.',
        '1': 'Bango',
        'name': 'Jina la Bango',
        'title': 'Kichwa cha Bango',
        'create': 'Unda Bango',
        'select1': 'Chagua bango',
        'select2': 'Chagua mabango',
        'new': 'Bango Jipya',
        'update': 'Sasisha Bango',
        'image': 'Picha ya Bango',
        'url': 'URL ya Lengo',
        'active': 'Amilifu',
        'startDate': 'Tarehe ya Kuanza',
        'endDate': 'Tarehe ya Kumalizika',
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
        '0': 'Hakuna kategoria zilizopatikana.',
        '1': 'Kategoria',
        'name': 'Jina la Kategoria',
        'create': 'Unda Kategoria',
        'select1': 'Chagua kategoria',
        'select2': 'Chagua kategoria',
        'new': 'Kategoria Mpya',
        'update': 'Sasisha Kategoria',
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
        '0': 'Hakuna maagizo yaliyopatikana.',
        '1': 'Agizo',
        'number': 'Nambari ya Agizo',
        'create': 'Unda Agizo',
        'select1': 'Chagua agizo',
        'select2': 'Chagua maagizo',
        'new': 'Agizo Jipya',
        'update': 'Sasisha Agizo',
        'orderStatus': 'Hali ya Agizo',
        'orderDate': 'Tarehe ya Agizo',
        'orderTotal': 'Jumla ya Agizo',
        'customer': 'Mteja',
        'items': 'Vitu',
        'pending': 'Inasubiri',
        'processing': 'Inashughulikiwa',
        'shipped': 'Imetumwa',
        'delivered': 'Imewasilishwa',
        'cancelled': 'Imefutwa',
        'statusColumn': 'Hali',
        'ordersColumn': 'Maagizo',
        'totalsColumn': 'Jumla',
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
        '0': 'Hakuna wateja walioopatikana.',
        '1': 'Mteja',
        'name': 'Jina la Mteja',
        'email': 'Barua pepe',
        'phone': 'Simu',
        'address': 'Anwani',
        'create': 'Unda Mteja',
        'select1': 'Chagua mteja',
        'select2': 'Chagua wateja',
        'new': 'Mteja Mpya',
        'update': 'Sasisha Mteja',
        'details': 'Maelezo ya Mteja',
        'contact': 'Maelezo ya Mawasiliano',
        'shipping': 'Anwani ya Usafirishaji',
        'billing': 'Anwani ya Malipo',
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
        '0': 'Hakuna bidhaa zilizopatikana.',
        '1': 'Bidhaa',
        'name': 'Jina la Bidhaa',
        'title': 'Kichwa cha Bidhaa',
        'description': 'Maelezo',
        'price': 'Bei',
        'salePrice': 'Bei ya Uuzaji',
        'stock': 'Hifadhi',
        'sku': 'SKU',
        'create': 'Unda Bidhaa',
        'select1': 'Chagua bidhaa',
        'select2': 'Chagua bidhaa',
        'new': 'Bidhaa Mpya',
        'update': 'Sasisha Bidhaa',
        'edit': 'Hariri Bidhaa',
        'image': 'Picha ya Bidhaa',
        'images': 'Picha za Bidhaa',
        'thumbnail': 'Kidude',
        'brand': 'Alama',
        'category': 'Kategoria',
        'categories': 'Kategoria',
        'variations': 'Tofauti',
        'attributes': 'Sifa',
        'creating': 'Inaunda Bidhaa',
        'congratulations': 'Hongera',
        'goToProducts': 'Nenda kwa Bidhaa',
        'removeVariations': 'Ondoa Tofauti',
        'generateVariations': 'Tengeneza Tofauti',
        'generateVariationsMessage': 'Mara tofauti zikiundwa, huwezi kuongeza sifa zaidi. Ili kuongeza sifa zaidi, lazima ufute mojawapo ya sifa.',
        'generate': 'Tengeneza',
        'thumbnailImage': 'Picha ya Kidude',
        'additionalImages': 'Picha za Ziada',
        'sold': 'Imeuzwa',
        'productDate': 'Tarehe',
        'actions': 'Vitendo',
        'stockPricing': 'Hifadhi na Bei',
        'allImages': 'Picha Zote za Bidhaa',
        'basicInformation': 'Taarifa za Msingi',
        'productTitle': 'Kichwa cha Bidhaa',
        'productDescription': 'Maelezo ya Bidhaa',
        'addProductDescription': 'Ongeza Maelezo ya Bidhaa hapa...',
        'productThumbnail': 'Kidude cha Bidhaa',
        'addThumbnail': 'Ongeza Kidude',
        'updateThumbnail': 'Sasisha Kidude',
        'productType': 'Aina ya Bidhaa',
        'single': 'Moja',
        'variable': 'Inayobadilika',
        'selectCategories': 'Chagua Kategoria',
        'productVariations': 'Tofauti za Bidhaa',
        'noVariations': 'Hakuna tofauti zilizoongezwa kwa bidhaa hii',
        'visibility': 'Mwonekano',
        'discard': 'Tupa',
        'saveChanges': 'Hifadhi Mabadiliko',
        'selectBrand': 'Tafadhali chagua alama kwa bidhaa hii',
        'selectThumbnail': 'Tafadhali ongeza picha ya kidude kwa bidhaa hii',
        'variationDataError': 'Tafadhali angalia data ya tofauti zako — baadhi ya sehemu hazifai',
        'variationRowError': 'Tofauti #n ina data batili au inakosekana',
        'productDataAndVariations': 'Data ya Bidhaa, Sifa na Tofauti',
        'productCategories': 'Kategoria za Bidhaa',
        'uploadingProduct': 'Subiri kidogo, bidhaa yako inapakiwa…',
        'updatingProduct': 'Subiri kidogo, bidhaa yako inasasishwa…',
        'productCreated': 'Bidhaa yako imeundwa!',
        'productUpdated': 'Bidhaa yako imesasishwa!',
        'unsavedAttributeWarning': 'Una maandishi ya sifa ambayo hayajahifadhiwa. Tafadhali gonga Ongeza au futa sehemu kabla ya kuwasilisha.',
        'selectCategory': 'Tafadhali chagua angalau kategoria moja kwa bidhaa hii',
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
        '0': 'Hakuna midia iliyopatikana.',
        '1': 'Midia',
        'upload': 'Pakia Midia',
        'selectMedia': 'Chagua Midia',
        'folder': 'Folda',
        'file': 'Faili',
        'image': 'Picha',
        'video': 'Video',
        'document': 'Hati',
        'selectImages': 'Chagua Picha',
        'uploadImages': 'Pakia Picha',
        'selectFolder': 'Chagua Folda',
        'selectFolderMessage': 'Tafadhali chagua folda ya kupakia picha',
        'uploadConfirm': 'Je, una uhakika unataka kupakia picha zote?',
        'uploading': 'Inapakia Picha',
        'uploadingMessage': 'Subiri, picha zako zinapakiwa...',
        'deleteConfirm': 'Je, una uhakika unataka kufuta picha hii?',
        'uploadError': 'Hitilafu ilitokea wakati wa kupakia picha zako',
        'dragDrop': 'Buruta na Acha Picha hapa',
        'addImages': 'Ongeza Picha',
        'loadError': 'Hitilafu kupata picha kutoka kwa hifadhidata',
        'deleteSuccess': 'Picha imefutwa kwa mafanikio kutoka kwa hifadhi',
        'deleteError': 'Kufuta picha kumeshindwa',
        'selectImageSource': 'Chagua Chanzo cha Picha',
        'takePhoto': 'Piga Picha',
        'fromGallery': 'Chagua kutoka Galeria',
        'mediaLibrary': 'Maktaba ya Midia',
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
        '0': 'Hakuna mipangilio iliyopatikana',
        '1': 'Mpangilio',
        'all': 'Mipangilio ya Biashara',
        'free': 'Kiwango cha Usafirishaji Bure',
        'tax': 'Kiwango cha Kodi',
        'shipping': 'Gharama ya Usafirishaji',
        'shopActive': 'Duka Liko Wazi',
        'shopInactive': 'Duka Limefungwa',
        'shopActiveDescription': 'Linapofungwa, duka na bidhaa vinafichwa kutoka kwa wateja.',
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
        '0': 'Hakuna wasifu uliopatikana',
        '1': 'Wasifu',
        'uname': 'Jina la Mtumiaji',
        'status': 'Hali',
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
        'title': 'Dashibodi',
        'salesTotal': 'Jumla ya Mauzo',
        'averageSales': 'Thamani ya Wastani ya Agizo',
        'totalOrders': 'Jumla ya Maagizo',
        'activeProducts': 'Bidhaa Amilifu',
        'visitors': 'Wageni',
        'sinceLastMonth': 'Tangu mwezi uliopita',
        'noData': '--',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String get create => 'Unda';

  @override
  String get cancel => 'Ghairi';

  @override
  String get confirm => 'Thibitisha';

  @override
  String get save => 'Hifadhi';

  @override
  String get update => 'Sasisha';

  @override
  String get featured => 'Iliyoangaziwa';

  @override
  String get name => 'Jina';

  @override
  String get bizname => 'Jina la Biashara';

  @override
  String get searchHere => 'Tafuta hapa';

  @override
  String get error => 'Hitilafu';

  @override
  String get success => 'Mafanikio';

  @override
  String get actions => 'Vitendo';

  @override
  String get date => 'Tarehe';

  @override
  String get role => 'Jukumu';

  @override
  String get registered => 'Imesajiliwa';

  @override
  String get fetchDataError => 'Hitilafu ilitokea wakati wa kupata data!';

  @override
  String get deleteItemError => 'Hitilafu ilitokea wakati wa kufuta kipengele!';

  @override
  String get updateItemError => 'Hitilafu ilitokea wakati wa kusasisha kipengele!';

  @override
  String get createItemError => 'Hitilafu ilitokea wakati wa kuunda kipengele!';

  @override
  String get deleteItem => 'Futa Kipengele';

  @override
  String get deleteAsk => 'Je, una uhakika unataka kufuta kipengele hiki?';

  @override
  String get itemDeleted => 'Kipengele kimefutwa';

  @override
  String get deleteSuccess => 'Kipengele kimefutwa kwa mafanikio';

  @override
  String get updateSuccess => 'Kipengele kimesasishwa kwa mafanikio';

  @override
  String get createSuccess => 'Kipengele kimeundwa kwa mafanikio';

  @override
  String nFrontshop(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'home': 'Nyumbani',
        'store': 'Duka',
        'wishlist': 'Orodha ya Matakwa',
        'profile': 'Wasifu',
        'search': 'Tafuta',
        'cart': 'Kikapu',
        'checkout': 'Malipo',
        'checkoutAmount': 'Malipo',
        'orders': 'Maagizo Yangu',
        'productDetails': 'Maelezo ya Bidhaa',
        'reviews': 'Maoni',
        'reviewsAndRatings': 'Maoni na Viwango',
        'brands': 'Alama',
        'shops': 'Maduka',
        'brandsAndShops': 'Alama na Maduka',
        'categories': 'Kategoria',
        'popularCategories': 'Kategoria Maarufu',
        'allProducts': 'Bidhaa Zote',
        'featuredProducts': 'Bidhaa Zilizoangaziwa',
        'popularProducts': 'Bidhaa Maarufu',
        'specialOffer': 'Ofa Maalum',
        'viewAll': 'Angalia Zote',
        'addToCart': 'Ongeza kwenye Kikapu',
        'buyNow': 'Nunua Sasa',
        'placeOrder': 'Weka Agizo',
        'orderReview': 'Mapitio ya Agizo',
        'orderSuccess': 'Mafanikio! Agizo lako limewekwa',
        'price': 'Bei',
        'stock': 'Hifadhi',
        'status': 'Hali',
        'inStock': 'Ipo Stokuni',
        'outOfStock': 'Haipatikani',
        'description': 'Maelezo',
        'attributes': 'Sifa',
        'variations': 'Tofauti',
        'colors': 'Rangi',
        'size': 'Ukubwa',
        'quantity': 'Idadi',
        'subtotal': 'Jumla Ndogo',
        'total': 'Jumla ya Bei',
        'shippingFee': 'Ada ya Usafirishaji',
        'taxFee': 'Ada ya Kodi',
        'paymentMethod': 'Njia ya Malipo',
        'billingAddress': 'Anwani ya Malipo',
        'change': 'Badilisha',
        'close': 'Funga',
        'noDataFound': 'Hakuna data iliyopatikana!',
        'youMightLike': 'Unaweza kupenda',
        'featuredBrands': 'Alama Zilizoangaziwa',
        'apply': 'Tumia',
        'clear': 'Futa',
        'filter': 'Chuja',
        'sortBy': 'Panga Kwa',
        'priceLowest': 'Bei: Chini hadi Juu',
        'priceHighest': 'Bei: Juu hadi Chini',
        'newest': 'Mpya Zaidi',
        'popular': 'Maarufu',
        'rating': 'Kiwango',
        'ratingAndShare': 'Kiwango na Shiriki',
        'share': 'Shiriki',
        'writeReview': 'Andika Maoni',
        'submitReview': 'Wasilisha Maoni',
        'rateYourPurchases': 'Kadiria manunuzi yako',
        'ratingsFromVerifiedPurchases': 'Viwango na maoni vinatoka kwa watu ambao wamenunua bidhaa hii.',
        'noReviewsYet': 'Hakuna maoni bado.',
        'alreadyReviewed': 'Tayari umeweka maoni kwa bidhaa hii.',
        'replyToReview': 'Jibu maoni',
        'writeYourReply': 'Andika jibu lako...',
        'shopRating': 'Kiwango cha Duka',
        'lowStock': 'Hifadhi ndogo',
        'lowStockWarning': '#n tu zimebaki stokuni',
        'showMore': 'Onyesha zaidi',
        'showLess': 'Onyesha kidogo',
        'readMore': 'Soma zaidi',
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
        'title': 'Wasifu',
        'accountDetails': 'Maelezo ya Akaunti',
        'username': 'Jina la Mtumiaji',
        'email': 'Barua pepe',
        'currency': 'Sarafu',
        'language': 'Lugha',
        'deleteAccount': 'Futa Akaunti',
        'editUsername': 'Hariri Jina la Mtumiaji',
        'save': 'Hifadhi',
        'usernameEmpty': 'Jina la mtumiaji haliwezi kuwa tupu',
        'selectCurrency': 'Chagua Sarafu',
        'selectLanguage': 'Chagua Lugha',
        'english': 'English',
        'french': 'Français',
        'sw': 'Kiswahili',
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
        'account': 'Akaunti',
        'myEasyriz': 'Easyriz Yangu',
        'myAddresses': 'Anwani Zangu',
        'myAddressesSub': 'Weka anwani ya utoaji',
        'myCart': 'Kikapu Changu',
        'myCartSub': 'Simamia vitu kwenye kikapu',
        'myOrders': 'Maagizo Yangu',
        'myOrdersSub': 'Fuatilia hali na historia ya agizo lako',
        'goToShop': 'Nenda kwenye duka langu',
        'signIn': 'Ingia',
        'signUp': 'Jisajili',
        'logout': 'Toka',
        'appVersion': 'Toleo la Programu',
        'build': 'Muundo',
        'preferences': 'Mapendeleo',
        'biometricSignIn': 'Ingia kwa biometriki',
        'biometricSignInSub': 'Tumia alama ya kidole au Kitambulisho cha Uso kufungua programu',
        'biometricConfirmEnable': 'Thibitisha kuwezesha kuingia kwa biometriki',
        'biometricUnlock': 'Fungua kwa biometriki',
        'biometricUnlockPrompt': 'Tumia biometriki yako kufungua EasyRiz',
        'biometricFailed': 'Uthibitisho wa biometriki umeshindwa',
        'signInWithPassword': 'Ingia kwa nenosiri badala yake',
        'welcomeBack': 'Karibu tena',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String noCurrencyProducts(String currency) {
    return 'Hakuna bidhaa zinazopatikana katika $currency. Badilisha sarafu yako katika mipangilio ya wasifu.';
  }

  @override
  String noCurrencyProductsIn(String context, String currency) {
    return 'Hakuna bidhaa katika $context katika $currency.';
  }

  @override
  String get selectLanguage => 'Chagua Lugha';

  @override
  String get language => 'Lugha';

  @override
  String get homeAppbarTitle => 'Siku nzuri ya kununua?';

  @override
  String get homeAppbarSubTitle => 'Kuangalia madirisha si hatari';

  @override
  String get searchProducts => 'Tafuta bidhaa ...';

  @override
  String get searchBrands => 'Tafuta alama ...';

  @override
  String get checkProductsByShop => 'Angalia bidhaa kwa duka';

  @override
  String get orDivider => 'au';

  @override
  String get continueWithGoogle => 'Endelea na Google';

  @override
  String get noAccount => 'Huna akaunti? ';

  @override
  String get goToAppMenu => 'Menyu ya Programu';

  @override
  String get goToAppMenuPrefix => 'Nenda kwa ';

  @override
  String get installAppBannerMessage => 'Get the EasyRiz app for a better experience';

  @override
  String get installAppBannerAction => 'Get the app';

  @override
  String get installAppBannerDismiss => 'Dismiss';
}
