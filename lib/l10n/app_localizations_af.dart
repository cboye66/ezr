// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Afrikaans (`af`).
class AppLocalizationsAf extends AppLocalizations {
  AppLocalizationsAf([String locale = 'af']) : super(locale);

  @override
  String get helloWorld => 'Hallo Wêreld!';

  @override
  String get amount => 'Bedrag';

  @override
  String get code404 => 'Waarheen gaan ons van hier';

  @override
  String get code404b => 'Hoe het ons in \'n onvoltooide gebou beland';

  @override
  String nSideBarItems(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'media': 'Media',
        'categories': 'Kategorieë',
        'banners': 'Vaandels',
        'products': 'Produkte',
        'orders': 'Bestellings',
        'brands': 'Handelsmerke',
        'customers': 'Gebruikers',
        'settings': 'Instellings',
        'profile': 'Profiel',
        'logout': 'Afmeld',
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
        '0': 'Geen handelsmerke gevind nie.',
        '1': 'Handelsmerk',
        'name': 'Handelsmerknaam',
        'create': 'Skep Handelsmerk',
        'select1': 'Kies handelsmerk',
        'select2': 'Kies handelsmerke',
        'new': 'Nuwe Handelsmerk',
        'update': 'Werk Handelsmerk Op',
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
        '0': 'Geen vaandels gevind nie.',
        '1': 'Vaandel',
        'name': 'Vaandelnaam',
        'title': 'Vaandeltitel',
        'create': 'Skep Vaandel',
        'select1': 'Kies vaandel',
        'select2': 'Kies vaandels',
        'new': 'Nuwe Vaandel',
        'update': 'Werk Vaandel Op',
        'image': 'Vaandelbeeld',
        'url': 'Teiken-URL',
        'active': 'Aktief',
        'startDate': 'Begindatum',
        'endDate': 'Einddatum',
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
        '0': 'Geen kategorieë gevind nie.',
        '1': 'Kategorie',
        'name': 'Kategorienaam',
        'create': 'Skep Kategorie',
        'select1': 'Kies kategorie',
        'select2': 'Kies kategorieë',
        'new': 'Nuwe Kategorie',
        'update': 'Werk Kategorie Op',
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
        '0': 'Geen bestellings gevind nie.',
        '1': 'Bestelling',
        'number': 'Bestellingnommer',
        'create': 'Skep Bestelling',
        'select1': 'Kies bestelling',
        'select2': 'Kies bestellings',
        'new': 'Nuwe Bestelling',
        'update': 'Werk Bestelling Op',
        'orderStatus': 'Bestelstatus',
        'orderDate': 'Besteldatum',
        'orderTotal': 'Bestellingtotaal',
        'customer': 'Kliënt',
        'items': 'Items',
        'pending': 'Hangende',
        'processing': 'Verwerk',
        'shipped': 'Gestuur',
        'delivered': 'Afgelewer',
        'cancelled': 'Gekanselleer',
        'statusColumn': 'Status',
        'ordersColumn': 'Bestellings',
        'totalsColumn': 'Totaal',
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
        '0': 'Geen kliënte gevind nie.',
        '1': 'Kliënt',
        'name': 'Kliëntnaam',
        'email': 'E-pos',
        'phone': 'Telefoon',
        'address': 'Adres',
        'create': 'Skep Kliënt',
        'select1': 'Kies kliënt',
        'select2': 'Kies kliënte',
        'new': 'Nuwe Kliënt',
        'update': 'Werk Kliënt Op',
        'details': 'Kliëntbesonderhede',
        'contact': 'Kontakbesonderhede',
        'shipping': 'Aflewer-adres',
        'billing': 'Faktuuradres',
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
        '0': 'Geen produkte gevind nie.',
        '1': 'Produk',
        'name': 'Produknaam',
        'title': 'Produktitel',
        'description': 'Beskrywing',
        'price': 'Prys',
        'salePrice': 'Verkoopprys',
        'stock': 'Voorraad',
        'sku': 'SKU',
        'create': 'Skep Produk',
        'select1': 'Kies produk',
        'select2': 'Kies produkte',
        'new': 'Nuwe Produk',
        'update': 'Werk Produk Op',
        'edit': 'Redigeer Produk',
        'image': 'Produkbeeld',
        'images': 'Produkbeelde',
        'thumbnail': 'Duimnael',
        'brand': 'Handelsmerk',
        'category': 'Kategorie',
        'categories': 'Kategorieë',
        'variations': 'Variasies',
        'attributes': 'Eienskappe',
        'creating': 'Skep Produk',
        'congratulations': 'Geluk',
        'goToProducts': 'Gaan na Produkte',
        'removeVariations': 'Verwyder Variasies',
        'generateVariations': 'Genereer Variasies',
        'generateVariationsMessage': 'Sodra die variasies geskep is, kan jy nie meer eienskappe byvoeg nie. Om meer eienskappe by te voeg, moet jy enige van die eienskappe verwyder.',
        'generate': 'Genereer',
        'thumbnailImage': 'Duimnael-beeld',
        'additionalImages': 'Bykomende Beelde',
        'sold': 'Verkoop',
        'productDate': 'Datum',
        'actions': 'Aksies',
        'stockPricing': 'Voorraad & Pryse',
        'allImages': 'Alle Produkbeelde',
        'basicInformation': 'Basiese Inligting',
        'productTitle': 'Produktitel',
        'productDescription': 'Produkbeskrywing',
        'addProductDescription': 'Voeg jou Produkbeskrywing hier by...',
        'productThumbnail': 'Produk Duimnael',
        'addThumbnail': 'Voeg Duimnael By',
        'updateThumbnail': 'Werk Duimnael Op',
        'productType': 'Produk Tipe',
        'single': 'Enkelvoudig',
        'variable': 'Veranderlik',
        'selectCategories': 'Kies Kategorieë',
        'productVariations': 'Produk Variasies',
        'noVariations': 'Geen variasies bygevoeg vir hierdie produk nie',
        'visibility': 'Sigbaarheid',
        'discard': 'Weggooi',
        'saveChanges': 'Stoor Veranderinge',
        'selectBrand': 'Kies asseblief \'n handelsmerk vir hierdie produk',
        'selectThumbnail': 'Voeg asseblief \'n duimnael-beeld by vir hierdie produk',
        'variationDataError': 'Kontroleer asseblief jou variasiedata — sommige velde is ongeldig',
        'variationRowError': 'Variasie #n het ongeldige of ontbrekende data',
        'productDataAndVariations': 'Produkdata, Eienskappe en Variasies',
        'productCategories': 'Produkkategorieë',
        'uploadingProduct': 'Wag \'n bietjie, jou produk laai op…',
        'updatingProduct': 'Wag \'n bietjie, jou produk word opgedateer…',
        'productCreated': 'Jou produk is geskep!',
        'productUpdated': 'Jou produk is opgedateer!',
        'unsavedAttributeWarning': 'Jy het ongestoorde eienskapsteks. Tik asseblief Voeg By of maak die veld leeg voor jy indien.',
        'selectCategory': 'Kies asseblief ten minste een kategorie vir hierdie produk',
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
        '0': 'Geen media gevind nie.',
        '1': 'Media',
        'upload': 'Laai Media Op',
        'selectMedia': 'Kies Media',
        'folder': 'Vouer',
        'file': 'Lêer',
        'image': 'Beeld',
        'video': 'Video',
        'document': 'Dokument',
        'selectImages': 'Kies Beelde',
        'uploadImages': 'Laai Beelde Op',
        'selectFolder': 'Kies Vouer',
        'selectFolderMessage': 'Kies asseblief die vouer om beelde op te laai',
        'uploadConfirm': 'Is jy seker jy wil al die beelde oplaai?',
        'uploading': 'Laai Beelde Op',
        'uploadingMessage': 'Wag \'n bietjie, jou beelde laai op...',
        'deleteConfirm': 'Is jy seker jy wil hierdie beeld uitvee?',
        'uploadError': 'Iets het verkeerd gegaan terwyl jou beelde opgelaai is',
        'dragDrop': 'Sleep en Los Beelde hier',
        'addImages': 'Voeg Beelde By',
        'loadError': 'Fout by die kry van beelde uit databasis',
        'deleteSuccess': 'Beeld suksesvol verwyder uit berging',
        'deleteError': 'Uitvee van beeld het misluk',
        'selectImageSource': 'Kies Beeldbron',
        'takePhoto': 'Neem Foto',
        'fromGallery': 'Kies uit Galery',
        'mediaLibrary': 'Media Biblioteek',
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
        '0': 'Geen instellings gevind nie',
        '1': 'Instelling',
        'all': 'Besigheids-instellings',
        'free': 'Gratis Versending Drempelwaarde',
        'tax': 'Belastingkoers',
        'shipping': 'Versendingkoste',
        'shopActive': 'Winkel Aktief',
        'shopInactive': 'Winkel Onaktief',
        'shopActiveDescription': 'Wanneer onaktief, is die winkel en produkte versteek van kliënte.',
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
        '0': 'Geen profiel gevind nie',
        '1': 'Profiel',
        'uname': 'Gebruikersnaam',
        'status': 'Status',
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
        'salesTotal': 'Verkooptotaal',
        'averageSales': 'Gemiddelde Bestelwaarde',
        'totalOrders': 'Totale Bestellings',
        'activeProducts': 'Aktiewe Produkte',
        'visitors': 'Besoekers',
        'sinceLastMonth': 'Sedert verlede maand',
        'noData': '--',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String get create => 'Skep';

  @override
  String get cancel => 'Kanselleer';

  @override
  String get confirm => 'Bevestig';

  @override
  String get save => 'Stoor';

  @override
  String get update => 'Opdateer';

  @override
  String get featured => 'Uitgestald';

  @override
  String get name => 'Naam';

  @override
  String get bizname => 'Besigheidsnaam';

  @override
  String get searchHere => 'Soek hier';

  @override
  String get error => 'Fout';

  @override
  String get success => 'Sukses';

  @override
  String get actions => 'Aksies';

  @override
  String get date => 'Datum';

  @override
  String get role => 'Rol';

  @override
  String get registered => 'Geregistreer';

  @override
  String get fetchDataError => '\'n Fout het voorgekom tydens die haal van data!';

  @override
  String get deleteItemError => '\'n Fout het voorgekom tydens die uitvee van die item!';

  @override
  String get updateItemError => '\'n Fout het voorgekom tydens die opdatering van die item!';

  @override
  String get createItemError => '\'n Fout het voorgekom tydens die skep van die item!';

  @override
  String get deleteItem => 'Vee Item Uit';

  @override
  String get deleteAsk => 'Is jy seker jy wil hierdie item uitvee?';

  @override
  String get itemDeleted => 'Item uitgevee';

  @override
  String get deleteSuccess => 'Die item is suksesvol uitgevee';

  @override
  String get updateSuccess => 'Die item is suksesvol opgedateer';

  @override
  String get createSuccess => 'Die item is suksesvol geskep';

  @override
  String nFrontshop(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'home': 'Tuis',
        'store': 'Winkel',
        'wishlist': 'Wenstelys',
        'profile': 'Profiel',
        'search': 'Soek',
        'cart': 'Mandjie',
        'checkout': 'Betaalkas',
        'checkoutAmount': 'Betaalkas',
        'orders': 'My Bestellings',
        'productDetails': 'Produkbesonderhede',
        'reviews': 'Resensies',
        'reviewsAndRatings': 'Resensie & Graderings',
        'brands': 'Handelsmerke',
        'shops': 'Winkels',
        'brandsAndShops': 'Handelsmerke en Winkels',
        'categories': 'Kategorieë',
        'popularCategories': 'Gewilde Kategorieë',
        'allProducts': 'Alle Produkte',
        'featuredProducts': 'Uitgestaalde Produkte',
        'popularProducts': 'Gewilde Produkte',
        'specialOffer': 'Spesiale Aanbieding',
        'viewAll': 'Sien Alles',
        'addToCart': 'Voeg by Mandjie',
        'buyNow': 'Koop Nou',
        'placeOrder': 'Plaas Bestelling',
        'orderReview': 'Bestelling Oorsig',
        'orderSuccess': 'Sukses! Jou bestelling is geplaas',
        'price': 'Prys',
        'stock': 'Voorraad',
        'status': 'Status',
        'inStock': 'In Voorraad',
        'outOfStock': 'Uit Voorraad',
        'description': 'Beskrywing',
        'attributes': 'Eienskappe',
        'variations': 'Variasie',
        'colors': 'Kleure',
        'size': 'Grootte',
        'quantity': 'Hoeveelheid',
        'subtotal': 'Subtotaal',
        'total': 'Totale Prys',
        'shippingFee': 'Versendingfooi',
        'taxFee': 'Belastingfooi',
        'paymentMethod': 'Betaalmetode',
        'billingAddress': 'Faktuuradres',
        'change': 'Verander',
        'close': 'Sluit',
        'noDataFound': 'Geen data gevind nie!',
        'youMightLike': 'Jy mag dalk hou van',
        'featuredBrands': 'Uitgestaalde Handelsmerke',
        'apply': 'Toepas',
        'clear': 'Duidelik',
        'filter': 'Filter',
        'sortBy': 'Sorteer Volgens',
        'priceLowest': 'Prys: Laag na Hoog',
        'priceHighest': 'Prys: Hoog na Laag',
        'newest': 'Nuutste',
        'popular': 'Gewild',
        'rating': 'Gradering',
        'ratingAndShare': 'Gradering & Deel',
        'share': 'Deel',
        'writeReview': 'Skryf \'n Resensie',
        'submitReview': 'Dien Resensie In',
        'rateYourPurchases': 'Gradeer jou aankope',
        'ratingsFromVerifiedPurchases': 'Graderings en resensies is van mense wat hierdie produk gekoop het.',
        'noReviewsYet': 'Nog geen resensies nie.',
        'alreadyReviewed': 'Jy het hierdie produk reeds resenseer.',
        'replyToReview': 'Antwoord op resensie',
        'writeYourReply': 'Skryf jou antwoord...',
        'shopRating': 'Winkelgradering',
        'lowStock': 'Lae voorraad',
        'lowStockWarning': 'Slegs #n oor in voorraad',
        'showMore': 'Wys meer',
        'showLess': 'Wys minder',
        'readMore': 'Lees meer',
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
        'title': 'Profiel',
        'accountDetails': 'Rekeningbesonderhede',
        'username': 'Gebruikersnaam',
        'email': 'E-pos',
        'currency': 'Geldeenheid',
        'language': 'Taal',
        'deleteAccount': 'Vee Rekening Uit',
        'editUsername': 'Redigeer Gebruikersnaam',
        'save': 'Stoor',
        'usernameEmpty': 'Gebruikersnaam kan nie leeg wees nie',
        'selectCurrency': 'Kies Geldeenheid',
        'selectLanguage': 'Kies Taal',
        'english': 'English',
        'french': 'Français',
        'af': 'Afrikaans',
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
        'account': 'Rekening',
        'myEasyriz': 'My Easyriz',
        'myAddresses': 'My Adresse',
        'myAddressesSub': 'Stel aflewer-adres in',
        'myCart': 'My Mandjie',
        'myCartSub': 'Bestuur items in mandjie',
        'myOrders': 'My Bestellings',
        'myOrdersSub': 'Volg jou bestellingstatus en geskiedenis',
        'goToShop': 'Gaan na my winkel',
        'signIn': 'Meld Aan',
        'signUp': 'Registreer',
        'logout': 'Afmeld',
        'appVersion': 'App Weergawe',
        'build': 'Bou',
        'preferences': 'Voorkeure',
        'biometricSignIn': 'Meld aan met biometrie',
        'biometricSignInSub': 'Gebruik vingerafdruk of Gesig-ID om die app te ontsluit',
        'biometricConfirmEnable': 'Bevestig om biometriese aanmelding te aktiveer',
        'biometricUnlock': 'Ontsluit met biometrie',
        'biometricUnlockPrompt': 'Gebruik jou biometrie om EasyRiz te ontsluit',
        'biometricFailed': 'Biometriese verifikasie het misluk',
        'signInWithPassword': 'Meld aan met wagwoord',
        'welcomeBack': 'Welkom terug',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String noCurrencyProducts(String currency) {
    return 'Geen produkte beskikbaar in $currency nie. Verander jou geldeenheid in profielinstellings.';
  }

  @override
  String noCurrencyProductsIn(String context, String currency) {
    return 'Geen produkte in $context in $currency nie.';
  }

  @override
  String get selectLanguage => 'Kies Taal';

  @override
  String get language => 'Taal';

  @override
  String get homeAppbarTitle => 'Goeie dag om te koop?';

  @override
  String get homeAppbarSubTitle => 'Venster-inkopies is onskadelik';

  @override
  String get searchProducts => 'Soek produkte ...';

  @override
  String get searchBrands => 'Soek handelsmerke ...';

  @override
  String get checkProductsByShop => 'Kyk produkte per winkel';

  @override
  String get orDivider => 'of';

  @override
  String get continueWithGoogle => 'Gaan voort met Google';

  @override
  String get noAccount => 'Het jy nie \'n rekening nie? ';

  @override
  String get goToAppMenu => 'App Kieslys';

  @override
  String get goToAppMenuPrefix => 'Gaan na ';

  @override
  String get installAppBannerMessage => 'Get the EasyRiz app for a better experience';

  @override
  String get installAppBannerAction => 'Get the app';

  @override
  String get installAppBannerDismiss => 'Dismiss';
}
