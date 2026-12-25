// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Lingala (`ln`).
class AppLocalizationsLn extends AppLocalizations {
  AppLocalizationsLn([String locale = 'ln']) : super(locale);

  @override
  String get helloWorld => 'Mbote Mokili!';

  @override
  String get amount => 'Montant';

  @override
  String get code404 => 'Tokende wapi sikoyo';

  @override
  String get code404b => 'Ndenge nini tokotika ndako oyo esukisami te';

  @override
  String nSideBarItems(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'media': 'Média',
        'categories': 'Bitúká',
        'banners': 'Banikele',
        'products': 'Biloko',
        'orders': 'Bikomande',
        'brands': 'Bamarke',
        'customers': 'Bato',
        'settings': 'Misakoli',
        'profile': 'Profili',
        'logout': 'Kobima',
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
        '0': 'Bamarke ezwamaki te.',
        '1': 'Marke',
        'name': 'Nkombo ya Marke',
        'create': 'Sálá Marke',
        'select1': 'Pona marke',
        'select2': 'Pona bamarke',
        'new': 'Marke ya sika',
        'update': 'Longola Marke',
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
        '0': 'Banikele ezwamaki te.',
        '1': 'Nikele',
        'name': 'Nkombo ya Nikele',
        'title': 'Motó ya Nikele',
        'create': 'Sálá Nikele',
        'select1': 'Pona nikele',
        'select2': 'Pona banikele',
        'new': 'Nikele ya sika',
        'update': 'Longola Nikele',
        'image': 'Elilingi ya Nikele',
        'url': 'URL ya Destinasyon',
        'active': 'Efungwami',
        'startDate': 'Lombu ya Kobanda',
        'endDate': 'Lombu ya Koleka',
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
        '0': 'Bitúká ezwamaki te.',
        '1': 'Kategori',
        'name': 'Nkombo ya Kategori',
        'create': 'Sálá Kategori',
        'select1': 'Pona kategori',
        'select2': 'Pona bitúká',
        'new': 'Kategori ya sika',
        'update': 'Longola Kategori',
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
        '0': 'Bikomande ezwamaki te.',
        '1': 'Komande',
        'number': 'Nambá ya Komande',
        'create': 'Sálá Komande',
        'select1': 'Pona komande',
        'select2': 'Pona bikomande',
        'new': 'Komande ya sika',
        'update': 'Longola Komande',
        'orderStatus': 'Situasyon ya Komande',
        'orderDate': 'Lombu ya Komande',
        'orderTotal': 'Palakani ya Komande',
        'customer': 'Mopɛsi',
        'items': 'Biloko',
        'pending': 'Ozali kosilisa',
        'processing': 'Ezali kosalema',
        'shipped': 'Etindamaki',
        'delivered': 'Ekómaki',
        'cancelled': 'Ekómisámaki te',
        'statusColumn': 'Situasyon',
        'ordersColumn': 'Bikomande',
        'totalsColumn': 'Palakani',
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
        '0': 'Bapɛsi ezwamaki te.',
        '1': 'Mopɛsi',
        'name': 'Nkombo ya Mopɛsi',
        'email': 'Email',
        'phone': 'Telefone',
        'address': 'Adiresi',
        'create': 'Sálá Mopɛsi',
        'select1': 'Pona mopɛsi',
        'select2': 'Pona bapɛsi',
        'new': 'Mopɛsi ya sika',
        'update': 'Longola Mopɛsi',
        'details': 'Makambo ya Mopɛsi',
        'contact': 'Makambo ya Boyokani',
        'shipping': 'Adiresi ya Kotinda',
        'billing': 'Adiresi ya Kobiya',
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
        '0': 'Biloko ezwamaki te.',
        '1': 'Eloko',
        'name': 'Nkombo ya Eloko',
        'title': 'Motó ya Eloko',
        'description': 'Kotalela',
        'price': 'Ntalo',
        'salePrice': 'Ntalo ya Kobɛta',
        'stock': 'Stoke',
        'sku': 'SKU',
        'create': 'Sálá Eloko',
        'select1': 'Pona eloko',
        'select2': 'Pona biloko',
        'new': 'Eloko ya sika',
        'update': 'Longola Eloko',
        'edit': 'Bengi Eloko',
        'image': 'Elilingi ya Eloko',
        'images': 'Baelilingi ya Eloko',
        'thumbnail': 'Elilingi ya moke',
        'brand': 'Marke',
        'category': 'Kategori',
        'categories': 'Bitúká',
        'variations': 'Bavaryasyon',
        'attributes': 'Bilendisi',
        'creating': 'Kozala kosala Eloko',
        'congratulations': 'Bondimi',
        'goToProducts': 'Kende na Biloko',
        'removeVariations': 'Longola Bavaryasyon',
        'generateVariations': 'Sálá Bavaryasyon',
        'generateVariationsMessage': 'Sima ya kosala bavaryasyon, okoki kolakisa bilendisi mingi lisusu te. Mpo na kolakisa bilendisi mingi, osengeli koboma moko ya bilendisi.',
        'generate': 'Sálá',
        'thumbnailImage': 'Elilingi ya moke',
        'additionalImages': 'Baelilingi ya Kolakisa',
        'sold': 'Kotekama',
        'productDate': 'Lombu',
        'actions': 'Misala',
        'stockPricing': 'Stoke & Ntalo',
        'allImages': 'Baelilingi nyonso ya Eloko',
        'basicInformation': 'Boyebi ya Liboso',
        'productTitle': 'Motó ya Eloko',
        'productDescription': 'Kotalela ya Eloko',
        'addProductDescription': 'Yaka kolakisa Kotalela ya Eloko awa...',
        'productThumbnail': 'Elilingi ya moke ya Eloko',
        'addThumbnail': 'Yaka kolakisa Elilingi ya moke',
        'updateThumbnail': 'Longola Elilingi ya moke',
        'productType': 'Ndenge ya Eloko',
        'single': 'Moko',
        'variable': 'Ya kobongola',
        'selectCategories': 'Pona Bitúká',
        'productVariations': 'Bavaryasyon ya Eloko',
        'noVariations': 'Bavaryasyon ezwami te mpo na eloko oyo',
        'visibility': 'Kolakisama',
        'discard': 'Bikisa',
        'saveChanges': 'Bomba Michange',
        'selectBrand': 'Yaka kopona marke mpo na eloko oyo',
        'selectThumbnail': 'Yaka kolakisa elilingi ya moke mpo na eloko oyo',
        'variationDataError': 'Talá data ya bavaryasyon — bibende mosusu ezali malamu te',
        'variationRowError': 'Varyasyon #n ezali na data ya malamu te to ekómi',
        'productDataAndVariations': 'Data ya Eloko, Bilendisi mpe Bavaryasyon',
        'productCategories': 'Bitúká ya Eloko',
        'uploadingProduct': 'Kóma pɛ, eloko na yo ezali kotindama…',
        'updatingProduct': 'Kóma pɛ, eloko na yo ezali kolongolama…',
        'productCreated': 'Eloko na yo esalamaki!',
        'productUpdated': 'Eloko na yo elongolami!',
        'unsavedAttributeWarning': 'Ozali na mongongo ya bilendisi ebombamaki te. Yaka kobeta Kolakisa to penza lopango liboso ya kotinda.',
        'selectCategory': 'Yaka kopona kategori moko pe mpo na eloko oyo',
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
        '0': 'Média ezwamaki te.',
        '1': 'Média',
        'upload': 'Tinda Média',
        'selectMedia': 'Pona Média',
        'folder': 'Dossier',
        'file': 'Failo',
        'image': 'Elilingi',
        'video': 'Vidéo',
        'document': 'Dokumɛnti',
        'selectImages': 'Pona Baelilingi',
        'uploadImages': 'Tinda Baelilingi',
        'selectFolder': 'Pona Dossier',
        'selectFolderMessage': 'Yaka kopona dossier mpo na kotinda baelilingi',
        'uploadConfirm': 'Ozali solo ya lolenge baelilingi nyonso?',
        'uploading': 'Kotinda Baelilingi',
        'uploadingMessage': 'Kóma pɛ, baelilingi na yo ezali kotindama...',
        'deleteConfirm': 'Ozali solo ya kolongola elilingi oyo?',
        'uploadError': 'Likambo mosusu ekómi tango ya kotinda baelilingi na yo',
        'dragDrop': 'Kɛnga mpe Pɛmbɛ Baelilingi awa',
        'addImages': 'Kolakisa Baelilingi',
        'loadError': 'Nkosa ya kozwa baelilingi na base ya data',
        'deleteSuccess': 'Elilingi elongolami malamu na stockage',
        'deleteError': 'Kolongola elilingi ekómi te',
        'selectImageSource': 'Pona Esika ya Elilingi',
        'takePhoto': 'Kanga Foto',
        'fromGallery': 'Pona na Galerie',
        'mediaLibrary': 'Libalale ya Média',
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
        '0': 'Misakoli ezwamaki te',
        '1': 'Misakoli',
        'all': 'Misakoli ya Bizinesi',
        'free': 'Ntalo ya Kotinda ya Ofele',
        'tax': 'Taux ya Taxe',
        'shipping': 'Ntalo ya Kotinda',
        'shopActive': 'Boutique Efungwami',
        'shopInactive': 'Boutique Efungwami te',
        'shopActiveDescription': 'Tango efungwami te, boutique mpe biloko ebombami na bapɛsi.',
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
        '0': 'Profili ezwamaki te',
        '1': 'Profili',
        'uname': 'Nkombo ya mosaleli',
        'status': 'Situasyon',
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
        'title': 'Tableau de Bord',
        'salesTotal': 'Palakani ya Bitɛki',
        'averageSales': 'Ntalo ya Mopanzi ya Komande',
        'totalOrders': 'Bikomande Nyonso',
        'activeProducts': 'Biloko Efungwami',
        'visitors': 'Bayekoli',
        'sinceLastMonth': 'Banda sanza eleki',
        'noData': '--',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String get create => 'Sálá';

  @override
  String get cancel => 'Sɛmbola';

  @override
  String get confirm => 'Nzela';

  @override
  String get save => 'Bomba';

  @override
  String get update => 'Longola';

  @override
  String get featured => 'Eloko ya liboso';

  @override
  String get name => 'Nkombo';

  @override
  String get bizname => 'Nkombo ya Bizinesi';

  @override
  String get searchHere => 'Sala bilɔngi awa';

  @override
  String get error => 'Nkosa';

  @override
  String get success => 'Elonga';

  @override
  String get actions => 'Misala';

  @override
  String get date => 'Lombu';

  @override
  String get role => 'Mosala';

  @override
  String get registered => 'Enregistré';

  @override
  String get fetchDataError => 'Nkosa ekómi tango ya kozwa data!';

  @override
  String get deleteItemError => 'Nkosa ekómi tango ya kolongola eloko!';

  @override
  String get updateItemError => 'Nkosa ekómi tango ya kolongola eloko!';

  @override
  String get createItemError => 'Nkosa ekómi tango ya kosala eloko!';

  @override
  String get deleteItem => 'Longola Eloko';

  @override
  String get deleteAsk => 'Ozali solo ya kolongola eloko oyo?';

  @override
  String get itemDeleted => 'Eloko elongolami';

  @override
  String get deleteSuccess => 'Eloko elongolami malamu';

  @override
  String get updateSuccess => 'Eloko elongolami malamu';

  @override
  String get createSuccess => 'Eloko esalamaki malamu';

  @override
  String nFrontshop(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'home': 'Ndako',
        'store': 'Boutique',
        'wishlist': 'Biloko nakipemi',
        'profile': 'Profili',
        'search': 'Koluka',
        'cart': 'Panier',
        'checkout': 'Kolɛmba',
        'checkoutAmount': 'Kolɛmba',
        'orders': 'Bikomande na ngai',
        'productDetails': 'Makambo ya Eloko',
        'reviews': 'Batatoli',
        'reviewsAndRatings': 'Batatoli & Maboto',
        'brands': 'Bamarke',
        'shops': 'Maboutique',
        'brandsAndShops': 'Bamarke mpe Maboutique',
        'categories': 'Bitúká',
        'popularCategories': 'Bitúká ya Kotumba',
        'allProducts': 'Biloko Nyonso',
        'featuredProducts': 'Biloko ya Liboso',
        'popularProducts': 'Biloko ya Kotumba',
        'specialOffer': 'Ofre ya Kokamwa',
        'viewAll': 'Talá Nyonso',
        'addToCart': 'Yaka na Panier',
        'buyNow': 'Sombá Sikoyo',
        'placeOrder': 'Posa Komande',
        'orderReview': 'Kotalela Komande',
        'orderSuccess': 'Elonga! Komande na yo esimbi',
        'price': 'Ntalo',
        'stock': 'Stoke',
        'status': 'Situasyon',
        'inStock': 'Ezali na Stoke',
        'outOfStock': 'Ezali na Stoke te',
        'description': 'Kotalela',
        'attributes': 'Bilendisi',
        'variations': 'Varyasyon',
        'colors': 'Balangi',
        'size': 'Bonene',
        'quantity': 'Moteyi',
        'subtotal': 'Soupalakani',
        'total': 'Palakani ya Ntalo',
        'shippingFee': 'Ntalo ya Kotinda',
        'taxFee': 'Ntalo ya Taxe',
        'paymentMethod': 'Ndenge ya Kobiya',
        'billingAddress': 'Adiresi ya Kobiya',
        'change': 'Bongola',
        'close': 'Fungola te',
        'noDataFound': 'Makambo ezwamaki te!',
        'youMightLike': 'Okolinga ekoki',
        'featuredBrands': 'Bamarke ya Liboso',
        'apply': 'Yaka',
        'clear': 'Pɛnja',
        'filter': 'Filtri',
        'sortBy': 'Tánga na',
        'priceLowest': 'Ntalo: ya moke na ya monene',
        'priceHighest': 'Ntalo: ya monene na ya moke',
        'newest': 'Ya sika',
        'popular': 'Ya Kotumba',
        'rating': 'Maboto',
        'ratingAndShare': 'Maboto & Kokabola',
        'share': 'Kokabola',
        'writeReview': 'Koloba Tatolelo',
        'submitReview': 'Tinda Tatolelo',
        'rateYourPurchases': 'Bóta maboto na bisomba na yo',
        'ratingsFromVerifiedPurchases': 'Maboto mpe batatoli ezwami na bato oyo basombi eloko oyo.',
        'noReviewsYet': 'Batatoli ezali naino te.',
        'alreadyReviewed': 'Otatoli kola eloko oyo.',
        'replyToReview': 'Yamba tatolelo',
        'writeYourReply': 'Koma eyamba na yo...',
        'shopRating': 'Maboto ya Boutique',
        'lowStock': 'Stoke ya moke',
        'lowStockWarning': '#n kaka ezali na stoke',
        'showMore': 'Lakisa mingi',
        'showLess': 'Lakisa moke',
        'readMore': 'Tángo lisusu',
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
        'title': 'Profili',
        'accountDetails': 'Makambo ya Compte',
        'username': 'Nkombo ya mosaleli',
        'email': 'Email',
        'currency': 'Monnaie',
        'language': 'Lokota',
        'deleteAccount': 'Longola Compte',
        'editUsername': 'Bengi Nkombo ya mosaleli',
        'save': 'Bomba',
        'usernameEmpty': 'Nkombo ya mosaleli ekoki kóma pamba te',
        'selectCurrency': 'Pona Monnaie',
        'selectLanguage': 'Pona Lokota',
        'english': 'English',
        'french': 'Français',
        'ln': 'Lingála',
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
        'account': 'Compte',
        'myEasyriz': 'EasyRiz na ngai',
        'myAddresses': 'Boadiresi na ngai',
        'myAddressesSub': 'Pona adiresi ya kotinda',
        'myCart': 'Panier na ngai',
        'myCartSub': 'Tánga biloko na panier',
        'myOrders': 'Bikomande na ngai',
        'myOrdersSub': 'Talá situasyon mpe mbano ya bikomande na yo',
        'goToShop': 'Kende na boutique na ngai',
        'signIn': 'Kɔtá',
        'signUp': 'Kóma',
        'logout': 'Kobima',
        'appVersion': 'Version ya Application',
        'build': 'Build',
        'preferences': 'Bilíki',
        'biometricSignIn': 'Kɔtá na biometrie',
        'biometricSignInSub': 'Sala empreinte ya mosapi to Face ID mpo na kofungola application',
        'biometricConfirmEnable': 'Nzela ya kosakola biometrie ya kɔtá',
        'biometricUnlock': 'Fungola na biometrie',
        'biometricUnlockPrompt': 'Sala biometrie na yo mpo na kofungola EasyRiz',
        'biometricFailed': 'Vérification ya biometrie ekómi te',
        'signInWithPassword': 'Kɔtá na mot de passe',
        'welcomeBack': 'Boyei malamu',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String noCurrencyProducts(String currency) {
    return 'Biloko ezali te na $currency. Bongola monnaie na yo na misakoli ya profili.';
  }

  @override
  String noCurrencyProductsIn(String context, String currency) {
    return 'Biloko ezali te na $context na $currency.';
  }

  @override
  String get selectLanguage => 'Pona Lokota';

  @override
  String get language => 'Lokota';

  @override
  String get homeAppbarTitle => 'Mokolo mya kitoko mpo na kosomba?';

  @override
  String get homeAppbarSubTitle => 'Kotala biloko te ezali na bobe';

  @override
  String get searchProducts => 'Luka biloko ...';

  @override
  String get searchBrands => 'Luka bamarke ...';

  @override
  String get checkProductsByShop => 'Talá biloko na boutique';

  @override
  String get orDivider => 'to';

  @override
  String get continueWithGoogle => 'Kóma na Google';

  @override
  String get noAccount => 'Ozali na compte te? ';

  @override
  String get goToAppMenu => 'Menu ya Application';

  @override
  String get goToAppMenuPrefix => 'Kende na ';

  @override
  String get installAppBannerMessage => 'Get the EasyRiz app for a better experience';

  @override
  String get installAppBannerAction => 'Get the app';

  @override
  String get installAppBannerDismiss => 'Dismiss';
}
