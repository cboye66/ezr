// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Yoruba (`yo`).
class AppLocalizationsYo extends AppLocalizations {
  AppLocalizationsYo([String locale = 'yo']) : super(locale);

  @override
  String get helloWorld => 'Báwo ni Ayé!';

  @override
  String get amount => 'Iye Owó';

  @override
  String get code404 => 'Ní bo ni a máa lọ láti ibí';

  @override
  String get code404b => 'Báwo ni a ṣe wọ inú ilé tí a kò parí';

  @override
  String nSideBarItems(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'media': 'Àwọn Fídíò',
        'categories': 'Àwọn Ẹ̀ka',
        'banners': 'Àwọn Àkọlé',
        'products': 'Àwọn Ọjà',
        'orders': 'Àwọn Àṣẹ',
        'brands': 'Àwọn Àmì Ọjà',
        'customers': 'Àwọn Olùmúlò',
        'settings': 'Ètò',
        'profile': 'Profáìlì',
        'logout': 'Jáde',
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
        '0': 'A kò rí àmì ọjà kankan.',
        '1': 'Àmì Ọjà',
        'name': 'Orúkọ Àmì Ọjà',
        'create': 'Ṣẹ̀dá Àmì Ọjà',
        'select1': 'Yan àmì ọjà',
        'select2': 'Yan àwọn àmì ọjà',
        'new': 'Àmì Ọjà Tuntun',
        'update': 'Ṣe Àtúnṣe Àmì Ọjà',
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
        '0': 'A kò rí àkọlé kankan.',
        '1': 'Àkọlé',
        'name': 'Orúkọ Àkọlé',
        'title': 'Àkọlé Ìpolongo',
        'create': 'Ṣẹ̀dá Àkọlé',
        'select1': 'Yan àkọlé',
        'select2': 'Yan àwọn àkọlé',
        'new': 'Àkọlé Tuntun',
        'update': 'Ṣe Àtúnṣe Àkọlé',
        'image': 'Àwòrán Àkọlé',
        'url': 'URL Afojúsí',
        'active': 'Ní Ìṣiṣẹ̀',
        'startDate': 'Ọjọ́ Ìbẹ̀rẹ̀',
        'endDate': 'Ọjọ́ Òpin',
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
        '0': 'A kò rí ẹ̀ka kankan.',
        '1': 'Ẹ̀ka',
        'name': 'Orúkọ Ẹ̀ka',
        'create': 'Ṣẹ̀dá Ẹ̀ka',
        'select1': 'Yan ẹ̀ka',
        'select2': 'Yan àwọn ẹ̀ka',
        'new': 'Ẹ̀ka Tuntun',
        'update': 'Ṣe Àtúnṣe Ẹ̀ka',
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
        '0': 'A kò rí àṣẹ kankan.',
        '1': 'Àṣẹ',
        'number': 'Nọ́mbà Àṣẹ',
        'create': 'Ṣẹ̀dá Àṣẹ',
        'select1': 'Yan àṣẹ',
        'select2': 'Yan àwọn àṣẹ',
        'new': 'Àṣẹ Tuntun',
        'update': 'Ṣe Àtúnṣe Àṣẹ',
        'orderStatus': 'Ipò Àṣẹ',
        'orderDate': 'Ọjọ́ Àṣẹ',
        'orderTotal': 'Àpapọ̀ Àṣẹ',
        'customer': 'Oníbàárà',
        'items': 'Àwọn Ohun',
        'pending': 'Dúró Títí',
        'processing': 'Ń Ṣe Iṣẹ̀',
        'shipped': 'Ti Ránṣẹ́',
        'delivered': 'Ti Dé',
        'cancelled': 'Ti Fagilé',
        'statusColumn': 'Ipò',
        'ordersColumn': 'Àwọn Àṣẹ',
        'totalsColumn': 'Àpapọ̀',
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
        '0': 'A kò rí oníbàárà kankan.',
        '1': 'Oníbàárà',
        'name': 'Orúkọ Oníbàárà',
        'email': 'Ímeèlì',
        'phone': 'Fóònù',
        'address': 'Àdírẹ́sì',
        'create': 'Ṣẹ̀dá Oníbàárà',
        'select1': 'Yan oníbàárà',
        'select2': 'Yan àwọn oníbàárà',
        'new': 'Oníbàárà Tuntun',
        'update': 'Ṣe Àtúnṣe Oníbàárà',
        'details': 'Àwọn Àlàyé Oníbàárà',
        'contact': 'Àwọn Àlàyé Ìbánisọ̀rọ̀',
        'shipping': 'Àdírẹ́sì Ìránsẹ́',
        'billing': 'Àdírẹ́sì Ìsan Owó',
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
        '0': 'A kò rí ọjà kankan.',
        '1': 'Ọjà',
        'name': 'Orúkọ Ọjà',
        'title': 'Àkọlé Ọjà',
        'description': 'Àpèjúwe',
        'price': 'Iye Owó',
        'salePrice': 'Iye Owó Tìtà',
        'stock': 'Àpamọ̀',
        'sku': 'SKU',
        'create': 'Ṣẹ̀dá Ọjà',
        'select1': 'Yan ọjà',
        'select2': 'Yan àwọn ọjà',
        'new': 'Ọjà Tuntun',
        'update': 'Ṣe Àtúnṣe Ọjà',
        'edit': 'Ṣàtúnṣe Ọjà',
        'image': 'Àwòrán Ọjà',
        'images': 'Àwọn Àwòrán Ọjà',
        'thumbnail': 'Àwòrán Kékeré',
        'brand': 'Àmì Ọjà',
        'category': 'Ẹ̀ka',
        'categories': 'Àwọn Ẹ̀ka',
        'variations': 'Àwọn Ìyípadà',
        'attributes': 'Àwọn Àpẹẹrẹ',
        'creating': 'Ń Ṣẹ̀dá Ọjà',
        'congratulations': 'Ìkíni',
        'goToProducts': 'Lọ sí Àwọn Ọjà',
        'removeVariations': 'Yọ Àwọn Ìyípadà Kúrò',
        'generateVariations': 'Ṣẹ̀dá Àwọn Ìyípadà',
        'generateVariationsMessage': 'Nígbà tí a bá ti ṣẹ̀dá àwọn ìyípadà, ìwọ kò lè ṣàfikún àwọn àpẹẹrẹ síi. Láti ṣàfikún àwọn àpẹẹrẹ síi, ìwọ ní láti pa èyíkèyí nínú àwọn àpẹẹrẹ run.',
        'generate': 'Ṣẹ̀dá',
        'thumbnailImage': 'Àwòrán Kékeré',
        'additionalImages': 'Àwọn Àwòrán Àfikún',
        'sold': 'Tà',
        'productDate': 'Ọjọ́',
        'actions': 'Àwọn Ìgbésẹ̀',
        'stockPricing': 'Àpamọ̀ & Iye Owó',
        'allImages': 'Gbogbo Àwọn Àwòrán Ọjà',
        'basicInformation': 'Àlàyé Àsà',
        'productTitle': 'Àkọlé Ọjà',
        'productDescription': 'Àpèjúwe Ọjà',
        'addProductDescription': 'Ṣàfikún Àpèjúwe Ọjà rẹ níbí...',
        'productThumbnail': 'Àwòrán Kékeré Ọjà',
        'addThumbnail': 'Ṣàfikún Àwòrán Kékeré',
        'updateThumbnail': 'Ṣe Àtúnṣe Àwòrán Kékeré',
        'productType': 'Irú Ọjà',
        'single': 'Kan Ṣoṣo',
        'variable': 'Oríṣiríṣi',
        'selectCategories': 'Yan Àwọn Ẹ̀ka',
        'productVariations': 'Àwọn Ìyípadà Ọjà',
        'noVariations': 'A kò ṣàfikún ìyípadà kankan fún ọjà yìí',
        'visibility': 'Ìfarahàn',
        'discard': 'Jọ Silẹ̀',
        'saveChanges': 'Pamọ̀ Àwọn Ìyípadà',
        'selectBrand': 'Jọ̀wọ́ yan àmì ọjà fún ọjà yìí',
        'selectThumbnail': 'Jọ̀wọ́ ṣàfikún àwòrán kékeré fún ọjà yìí',
        'variationDataError': 'Jọ̀wọ́ ṣàyẹ̀wò dátà ìyípadà rẹ — àwọn ìpamọ̀ kan kò wulo',
        'variationRowError': 'Ìyípadà #n ní dátà tó kò tọ̀ tàbí tó kò tó',
        'productDataAndVariations': 'Dátà Ọjà, Àwọn Àpẹẹrẹ àti Àwọn Ìyípadà',
        'productCategories': 'Àwọn Ẹ̀ka Ọjà',
        'uploadingProduct': 'Dúró díẹ̀, a ń gbé ọjà rẹ sókè…',
        'updatingProduct': 'Dúró díẹ̀, a ń ṣe àtúnṣe ọjà rẹ…',
        'productCreated': 'A ti ṣẹ̀dá ọjà rẹ!',
        'productUpdated': 'A ti ṣe àtúnṣe ọjà rẹ!',
        'unsavedAttributeWarning': 'Ìwọ ní ọ̀rọ̀ àpẹẹrẹ tí a kò tíì pamọ̀. Jọ̀wọ́ tẹ Ṣàfikún tàbí pa ìpamọ̀ kúrò ṣáájú fífilé.',
        'selectCategory': 'Jọ̀wọ́ yan ẹ̀ka kan tó kéré tán fún ọjà yìí',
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
        '0': 'A kò rí ìwé kankan.',
        '1': 'Ìwé',
        'upload': 'Gbé Ìwé Sókè',
        'selectMedia': 'Yan Ìwé',
        'folder': 'Àpò Ìwé',
        'file': 'Fáìlì',
        'image': 'Àwòrán',
        'video': 'Fídíò',
        'document': 'Ìwé Àṣẹ',
        'selectImages': 'Yan Àwọn Àwòrán',
        'uploadImages': 'Gbé Àwọn Àwòrán Sókè',
        'selectFolder': 'Yan Àpò Ìwé',
        'selectFolderMessage': 'Jọ̀wọ́ yan àpò ìwé láti gbé àwọn àwòrán sókè',
        'uploadConfirm': 'Ṣé o dájú pé o fẹ́ gbé gbogbo àwọn àwòrán sókè?',
        'uploading': 'Ń Gbé Àwọn Àwòrán Sókè',
        'uploadingMessage': 'Dúró díẹ̀, a ń gbé àwọn àwòrán rẹ sókè...',
        'deleteConfirm': 'Ṣé o dájú pé o fẹ́ pa àwòrán yìí run?',
        'uploadError': 'Nnkan kan ṣẹlẹ̀ nígbà tí a ń gbé àwọn àwòrán rẹ sókè',
        'dragDrop': 'Fà Àwọn Àwòrán Wọlé níbí',
        'addImages': 'Ṣàfikún Àwọn Àwòrán',
        'loadError': 'Àṣìṣe nínú gbígba àwọn àwòrán láti ìpamọ̀ dátà',
        'deleteSuccess': 'A ti pa àwòrán kúrò nínú ìpamọ̀ dátà',
        'deleteError': 'Ìpárẹ́ àwòrán kùnà',
        'selectImageSource': 'Yan Orísun Àwòrán',
        'takePhoto': 'Ya Fọ́tò',
        'fromGallery': 'Yan Láti Gáléri',
        'mediaLibrary': 'Ibi Ìpamọ̀ Ìwé',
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
        '0': 'A kò rí ètò kankan',
        '1': 'Ètò',
        'all': 'Àwọn Ètò Òwò',
        'free': 'Ìdí Ìránṣẹ́ Ọ̀fẹ́',
        'tax': 'Ìpele Owó-ori',
        'shipping': 'Owó Ìránṣẹ́',
        'shopActive': 'Ilé Ìtajà Ní Ìṣiṣẹ̀',
        'shopInactive': 'Ilé Ìtajà Kò Ní Ìṣiṣẹ̀',
        'shopActiveDescription': 'Nígbà tó kò ní ìṣiṣẹ̀, ilé ìtajà àti àwọn ọjà yóò farasin fún àwọn oníbàárà.',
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
        '0': 'A kò rí profáìlì kankan',
        '1': 'Profáìlì',
        'uname': 'Orúkọ Olùmúlò',
        'status': 'Ipò',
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
        'title': 'Pátápátá',
        'salesTotal': 'Àpapọ̀ Tìtà',
        'averageSales': 'Iye Àṣẹ Àárín',
        'totalOrders': 'Àpapọ̀ Àwọn Àṣẹ',
        'activeProducts': 'Àwọn Ọjà Tí Ń Ṣiṣẹ̀',
        'visitors': 'Àwọn Àlejò',
        'sinceLastMonth': 'Láti Oṣù Tó Kọjá',
        'noData': '--',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String get create => 'Ṣẹ̀dá';

  @override
  String get cancel => 'Fagilé';

  @override
  String get confirm => 'Jẹ́rìísí';

  @override
  String get save => 'Pamọ̀';

  @override
  String get update => 'Ṣe Àtúnṣe';

  @override
  String get featured => 'Tó Gbajúmọ̀';

  @override
  String get name => 'Orúkọ';

  @override
  String get bizname => 'Orúkọ Òwò';

  @override
  String get searchHere => 'Wá níbí';

  @override
  String get error => 'Àṣìṣe';

  @override
  String get success => 'Àṣeyọrí';

  @override
  String get actions => 'Àwọn Ìgbésẹ̀';

  @override
  String get date => 'Ọjọ́';

  @override
  String get role => 'Ipò Iṣẹ̀';

  @override
  String get registered => 'Ti Forúkọsílẹ̀';

  @override
  String get fetchDataError => 'Àṣìṣe kan ṣẹlẹ̀ nígbà tí a ń gbà dátà!';

  @override
  String get deleteItemError => 'Àṣìṣe kan ṣẹlẹ̀ nígbà tí a ń pa ohun kan run!';

  @override
  String get updateItemError => 'Àṣìṣe kan ṣẹlẹ̀ nígbà tí a ń ṣe àtúnṣe ohun kan!';

  @override
  String get createItemError => 'Àṣìṣe kan ṣẹlẹ̀ nígbà tí a ń ṣẹ̀dá ohun kan!';

  @override
  String get deleteItem => 'Pa Ohun Kan Run';

  @override
  String get deleteAsk => 'Ṣé o dájú pé o fẹ́ pa ohun yìí run?';

  @override
  String get itemDeleted => 'A ti pa ohun kan run';

  @override
  String get deleteSuccess => 'A ti pa ohun kan run ní àṣeyọrí';

  @override
  String get updateSuccess => 'A ti ṣe àtúnṣe ohun kan ní àṣeyọrí';

  @override
  String get createSuccess => 'A ti ṣẹ̀dá ohun kan ní àṣeyọrí';

  @override
  String nFrontshop(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'home': 'Ilé',
        'store': 'Ilé Ìtajà',
        'wishlist': 'Àtòjọ Àfẹ́',
        'profile': 'Profáìlì',
        'search': 'Wá',
        'cart': 'Agbọ̀n',
        'checkout': 'Sanwó',
        'checkoutAmount': 'Sanwó',
        'orders': 'Àwọn Àṣẹ Mi',
        'productDetails': 'Àwọn Àlàyé Ọjà',
        'reviews': 'Àwọn Àtunyẹ̀wò',
        'reviewsAndRatings': 'Àtunyẹ̀wò & Àṣeyọrí',
        'brands': 'Àwọn Àmì Ọjà',
        'shops': 'Àwọn Ilé Ìtajà',
        'brandsAndShops': 'Àwọn Àmì Ọjà àti Àwọn Ilé Ìtajà',
        'categories': 'Àwọn Ẹ̀ka',
        'popularCategories': 'Àwọn Ẹ̀ka Tó Gbajúmọ̀',
        'allProducts': 'Gbogbo Àwọn Ọjà',
        'featuredProducts': 'Àwọn Ọjà Tó Gbajúmọ̀',
        'popularProducts': 'Àwọn Ọjà Tó Fẹ́rẹ̀',
        'specialOffer': 'Ìfunni Pàtàkì',
        'viewAll': 'Wo Gbogbo',
        'addToCart': 'Ṣàfikún Sí Agbọ̀n',
        'buyNow': 'Ra Ní Ísinsìnyí',
        'placeOrder': 'Fi Àṣẹ Sí Ibẹ̀',
        'orderReview': 'Àtunyẹ̀wò Àṣẹ',
        'orderSuccess': 'Àṣeyọrí! A ti fi àṣẹ rẹ sí ibẹ̀',
        'price': 'Iye Owó',
        'stock': 'Àpamọ̀',
        'status': 'Ipò',
        'inStock': 'Wà Ní Àpamọ̀',
        'outOfStock': 'Kò Wà Ní Àpamọ̀',
        'description': 'Àpèjúwe',
        'attributes': 'Àwọn Àpẹẹrẹ',
        'variations': 'Ìyípadà',
        'colors': 'Àwọn Àwọ̀',
        'size': 'Ìwọ̀n',
        'quantity': 'Iye',
        'subtotal': 'Àpapọ̀ Kékeré',
        'total': 'Iye Owó Àpapọ̀',
        'shippingFee': 'Owó Ìránṣẹ́',
        'taxFee': 'Owó-ori',
        'paymentMethod': 'Ọ̀nà Ìsan Owó',
        'billingAddress': 'Àdírẹ́sì Ìsan Owó',
        'change': 'Yí Padà',
        'close': 'Pa',
        'noDataFound': 'A kò rí dátà kankan!',
        'youMightLike': 'O lè fẹ́',
        'featuredBrands': 'Àwọn Àmì Ọjà Tó Gbajúmọ̀',
        'apply': 'Lò',
        'clear': 'Pa Kúrò',
        'filter': 'Àyẹ̀wò',
        'sortBy': 'Ṣeto Ní Ìtọ́sọ́nà',
        'priceLowest': 'Iye Owó: Kékeré Sí Àgbà',
        'priceHighest': 'Iye Owó: Àgbà Sí Kékeré',
        'newest': 'Tuntun Jùlọ',
        'popular': 'Gbajúmọ̀',
        'rating': 'Àṣeyọrí',
        'ratingAndShare': 'Àṣeyọrí & Pín',
        'share': 'Pín',
        'writeReview': 'Kọ Àtunyẹ̀wò',
        'submitReview': 'Firanṣẹ́ Àtunyẹ̀wò',
        'rateYourPurchases': 'Ṣe Ìfẹ̀wọ́n fún àwọn rírà rẹ',
        'ratingsFromVerifiedPurchases': 'Àwọn ìfẹ̀wọ́n àti àtunyẹ̀wò wá láti ọ̀dọ̀ àwọn ènìyàn tí wọ́n ti ra ọjà yìí.',
        'noReviewsYet': 'Kò sí àtunyẹ̀wò kankan títí dòní.',
        'alreadyReviewed': 'Ìwọ ti ṣe àtunyẹ̀wò tẹ̀lẹ̀ fún ọjà yìí.',
        'replyToReview': 'Dáhùn sí àtunyẹ̀wò',
        'writeYourReply': 'Kọ ìdáhùn rẹ...',
        'shopRating': 'Àṣeyọrí Ilé Ìtajà',
        'lowStock': 'Àpamọ̀ Díẹ̀',
        'lowStockWarning': '#n péré ni ó kù nínú àpamọ̀',
        'showMore': 'Fi Síi Hàn',
        'showLess': 'Fi Díẹ̀ Hàn',
        'readMore': 'Ka Síi',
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
        'title': 'Profáìlì',
        'accountDetails': 'Àwọn Àlàyé Àkántì',
        'username': 'Orúkọ Olùmúlò',
        'email': 'Ímeèlì',
        'currency': 'Owó Orílẹ̀-èdè',
        'language': 'Èdè',
        'deleteAccount': 'Pa Àkántì Run',
        'editUsername': 'Ṣàtúnṣe Orúkọ Olùmúlò',
        'save': 'Pamọ̀',
        'usernameEmpty': 'Orúkọ Olùmúlò kò lè ṣófo',
        'selectCurrency': 'Yan Owó Orílẹ̀-èdè',
        'selectLanguage': 'Yan Èdè',
        'english': 'English',
        'french': 'Français',
        'yo': 'Yorùbá',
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
        'account': 'Àkántì',
        'myEasyriz': 'Easyriz Mi',
        'myAddresses': 'Àwọn Àdírẹ́sì Mi',
        'myAddressesSub': 'Ṣètò àdírẹ́sì ìránṣẹ́',
        'myCart': 'Agbọ̀n Mi',
        'myCartSub': 'Ṣàkóso àwọn ohun nínú agbọ̀n',
        'myOrders': 'Àwọn Àṣẹ Mi',
        'myOrdersSub': 'Tọpasẹ ipò àti ìtàn àṣẹ rẹ',
        'goToShop': 'Lọ sí ilé ìtajà mi',
        'signIn': 'Wọlé',
        'signUp': 'Forúkọsílẹ̀',
        'logout': 'Jáde',
        'appVersion': 'Ìtúnjẹ Ètò',
        'build': 'Ilé',
        'preferences': 'Àwọn Ìfẹ́',
        'biometricSignIn': 'Wọlé pẹ̀lú Biometric',
        'biometricSignInSub': 'Lo ìtẹ̀wọ́n ọwọ́ tàbí Face ID láti ṣí ètò',
        'biometricConfirmEnable': 'Jẹ́rìísí láti mú Wíwọlé Biometric ṣiṣẹ̀',
        'biometricUnlock': 'Ṣí pẹ̀lú Biometric',
        'biometricUnlockPrompt': 'Lo biometric rẹ láti ṣí EasyRiz',
        'biometricFailed': 'Ìjẹ́rìísí Biometric kùnà',
        'signInWithPassword': 'Wọlé pẹ̀lú Ọ̀rọ̀ Aṣínà dípò',
        'welcomeBack': 'E káàbọ̀ padà',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String noCurrencyProducts(String currency) {
    return 'Kò sí ọjà tó wà ní $currency. Yí owó orílẹ̀-èdè rẹ padà nínú ètò profáìlì.';
  }

  @override
  String noCurrencyProductsIn(String context, String currency) {
    return 'Kò sí ọjà nínú $context ní $currency.';
  }

  @override
  String get selectLanguage => 'Yan Èdè';

  @override
  String get language => 'Èdè';

  @override
  String get homeAppbarTitle => 'Ọjọ́ rere fún ìrà?';

  @override
  String get homeAppbarSubTitle => 'Wíwo nìkan kò léwu';

  @override
  String get searchProducts => 'Wá àwọn ọjà ...';

  @override
  String get searchBrands => 'Wá àwọn àmì ọjà ...';

  @override
  String get checkProductsByShop => 'Ṣàyẹ̀wò àwọn ọjà ní ìlà ilé ìtajà';

  @override
  String get orDivider => 'tàbí';

  @override
  String get continueWithGoogle => 'Tẹ̀síwájú Pẹ̀lú Google';

  @override
  String get noAccount => 'Kò sí àkántì? ';

  @override
  String get goToAppMenu => 'Àkójọ Ètò';

  @override
  String get goToAppMenuPrefix => 'Lọ sí ';

  @override
  String get installAppBannerMessage => 'Get the EasyRiz app for a better experience';

  @override
  String get installAppBannerAction => 'Get the app';

  @override
  String get installAppBannerDismiss => 'Dismiss';
}
