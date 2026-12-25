// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get helloWorld => 'Hallo Welt!';

  @override
  String get amount => 'Betrag';

  @override
  String get code404 => 'Wo gehen wir von hier aus hin';

  @override
  String get code404b => 'Wie sind wir in ein unfertiges Gebäude gezogen';

  @override
  String nSideBarItems(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'media': 'Medien',
        'categories': 'Kategorien',
        'banners': 'Banner',
        'products': 'Produkte',
        'orders': 'Bestellungen',
        'brands': 'Marken',
        'customers': 'Benutzer',
        'settings': 'Einstellungen',
        'profile': 'Profil',
        'logout': 'Abmelden',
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
        '0': 'Keine Marken gefunden.',
        '1': 'Marke',
        'name': 'Markenname',
        'create': 'Marke erstellen',
        'select1': 'Marke auswählen',
        'select2': 'Marken auswählen',
        'new': 'Neue Marke',
        'update': 'Marke aktualisieren',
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
        '0': 'Keine Banner gefunden.',
        '1': 'Banner',
        'name': 'Bannername',
        'title': 'Bannertitel',
        'create': 'Banner erstellen',
        'select1': 'Banner auswählen',
        'select2': 'Banner auswählen',
        'new': 'Neuer Banner',
        'update': 'Banner aktualisieren',
        'image': 'Bannerbild',
        'url': 'Ziel-URL',
        'active': 'Aktiv',
        'startDate': 'Startdatum',
        'endDate': 'Enddatum',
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
        '0': 'Keine Kategorien gefunden.',
        '1': 'Kategorie',
        'name': 'Kategoriename',
        'create': 'Kategorie erstellen',
        'select1': 'Kategorie auswählen',
        'select2': 'Kategorien auswählen',
        'new': 'Neue Kategorie',
        'update': 'Kategorie aktualisieren',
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
        '0': 'Keine Bestellungen gefunden.',
        '1': 'Bestellung',
        'number': 'Bestellnummer',
        'create': 'Bestellung erstellen',
        'select1': 'Bestellung auswählen',
        'select2': 'Bestellungen auswählen',
        'new': 'Neue Bestellung',
        'update': 'Bestellung aktualisieren',
        'orderStatus': 'Bestellstatus',
        'orderDate': 'Bestelldatum',
        'orderTotal': 'Bestellsumme',
        'customer': 'Kunde',
        'items': 'Artikel',
        'pending': 'Ausstehend',
        'processing': 'In Bearbeitung',
        'shipped': 'Versandt',
        'delivered': 'Geliefert',
        'cancelled': 'Storniert',
        'statusColumn': 'Status',
        'ordersColumn': 'Bestellungen',
        'totalsColumn': 'Gesamt',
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
        '0': 'Keine Kunden gefunden.',
        '1': 'Kunde',
        'name': 'Kundenname',
        'email': 'E-Mail',
        'phone': 'Telefon',
        'address': 'Adresse',
        'create': 'Kunde erstellen',
        'select1': 'Kunde auswählen',
        'select2': 'Kunden auswählen',
        'new': 'Neuer Kunde',
        'update': 'Kunde aktualisieren',
        'details': 'Kundendetails',
        'contact': 'Kontaktdaten',
        'shipping': 'Lieferadresse',
        'billing': 'Rechnungsadresse',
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
        '0': 'Keine Produkte gefunden.',
        '1': 'Produkt',
        'name': 'Produktname',
        'title': 'Produkttitel',
        'description': 'Beschreibung',
        'price': 'Preis',
        'salePrice': 'Verkaufspreis',
        'stock': 'Bestand',
        'sku': 'SKU',
        'create': 'Produkt erstellen',
        'select1': 'Produkt auswählen',
        'select2': 'Produkte auswählen',
        'new': 'Neues Produkt',
        'update': 'Produkt aktualisieren',
        'edit': 'Produkt bearbeiten',
        'image': 'Produktbild',
        'images': 'Produktbilder',
        'thumbnail': 'Vorschaubild',
        'brand': 'Marke',
        'category': 'Kategorie',
        'categories': 'Kategorien',
        'variations': 'Variationen',
        'attributes': 'Attribute',
        'creating': 'Produkt wird erstellt',
        'congratulations': 'Glückwunsch',
        'goToProducts': 'Zu den Produkten',
        'removeVariations': 'Variationen entfernen',
        'generateVariations': 'Variationen generieren',
        'generateVariationsMessage': 'Sobald die Variationen erstellt wurden, können keine weiteren Attribute hinzugefügt werden. Um weitere Attribute hinzuzufügen, müssen Sie eines der Attribute löschen.',
        'generate': 'Generieren',
        'thumbnailImage': 'Vorschaubild',
        'additionalImages': 'Zusätzliche Bilder',
        'sold': 'Verkauft',
        'productDate': 'Datum',
        'actions': 'Aktionen',
        'stockPricing': 'Bestand & Preise',
        'allImages': 'Alle Produktbilder',
        'basicInformation': 'Grundlegende Informationen',
        'productTitle': 'Produkttitel',
        'productDescription': 'Produktbeschreibung',
        'addProductDescription': 'Fügen Sie hier Ihre Produktbeschreibung hinzu...',
        'productThumbnail': 'Produkt-Vorschaubild',
        'addThumbnail': 'Vorschaubild hinzufügen',
        'updateThumbnail': 'Vorschaubild aktualisieren',
        'productType': 'Produkttyp',
        'single': 'Einfach',
        'variable': 'Variabel',
        'selectCategories': 'Kategorien auswählen',
        'productVariations': 'Produktvariationen',
        'noVariations': 'Für dieses Produkt wurden keine Variationen hinzugefügt',
        'visibility': 'Sichtbarkeit',
        'discard': 'Verwerfen',
        'saveChanges': 'Änderungen speichern',
        'selectBrand': 'Bitte wählen Sie eine Marke für dieses Produkt',
        'selectThumbnail': 'Bitte fügen Sie ein Vorschaubild für dieses Produkt hinzu',
        'variationDataError': 'Bitte überprüfen Sie Ihre Variationsdaten — einige Felder sind ungültig',
        'variationRowError': 'Variation #n hat ungültige oder fehlende Daten',
        'productDataAndVariations': 'Produktdaten, Attribute und Variationen',
        'productCategories': 'Produktkategorien',
        'uploadingProduct': 'Bitte warten, Ihr Produkt wird hochgeladen…',
        'updatingProduct': 'Bitte warten, Ihr Produkt wird aktualisiert…',
        'productCreated': 'Ihr Produkt wurde erstellt!',
        'productUpdated': 'Ihr Produkt wurde aktualisiert!',
        'unsavedAttributeWarning': 'Sie haben ungespeicherten Attributtext. Bitte tippen Sie auf Hinzufügen oder leeren Sie das Feld, bevor Sie absenden.',
        'selectCategory': 'Bitte wählen Sie mindestens eine Kategorie für dieses Produkt',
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
        '0': 'Keine Medien gefunden.',
        '1': 'Medium',
        'upload': 'Medien hochladen',
        'selectMedia': 'Medien auswählen',
        'folder': 'Ordner',
        'file': 'Datei',
        'image': 'Bild',
        'video': 'Video',
        'document': 'Dokument',
        'selectImages': 'Bilder auswählen',
        'uploadImages': 'Bilder hochladen',
        'selectFolder': 'Ordner auswählen',
        'selectFolderMessage': 'Bitte wählen Sie den Ordner aus, in den die Bilder hochgeladen werden sollen',
        'uploadConfirm': 'Sind Sie sicher, dass Sie alle Bilder hochladen möchten?',
        'uploading': 'Bilder werden hochgeladen',
        'uploadingMessage': 'Bitte warten, Ihre Bilder werden hochgeladen...',
        'deleteConfirm': 'Sind Sie sicher, dass Sie dieses Bild löschen möchten?',
        'uploadError': 'Beim Hochladen Ihrer Bilder ist ein Fehler aufgetreten',
        'dragDrop': 'Bilder hier hineinziehen und ablegen',
        'addImages': 'Bilder hinzufügen',
        'loadError': 'Fehler beim Abrufen von Bildern aus der Datenbank',
        'deleteSuccess': 'Bild erfolgreich aus dem Speicher gelöscht',
        'deleteError': 'Löschen des Bildes fehlgeschlagen',
        'selectImageSource': 'Bildquelle auswählen',
        'takePhoto': 'Foto aufnehmen',
        'fromGallery': 'Aus Galerie auswählen',
        'mediaLibrary': 'Medienbibliothek',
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
        '0': 'Keine Einstellungen gefunden',
        '1': 'Einstellung',
        'all': 'Geschäftseinstellungen',
        'free': 'Schwelle für kostenlosen Versand',
        'tax': 'Steuersatz',
        'shipping': 'Versandkosten',
        'shopActive': 'Shop aktiv',
        'shopInactive': 'Shop inaktiv',
        'shopActiveDescription': 'Wenn inaktiv, sind Shop und Produkte für Kunden nicht sichtbar.',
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
        '0': 'Kein Profil gefunden',
        '1': 'Profil',
        'uname': 'Benutzername',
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
        'salesTotal': 'Gesamtumsatz',
        'averageSales': 'Durchschnittlicher Bestellwert',
        'totalOrders': 'Gesamtbestellungen',
        'activeProducts': 'Aktive Produkte',
        'visitors': 'Besucher',
        'sinceLastMonth': 'Seit letztem Monat',
        'noData': '--',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String get create => 'Erstellen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get confirm => 'Bestätigen';

  @override
  String get save => 'Speichern';

  @override
  String get update => 'Aktualisieren';

  @override
  String get featured => 'Empfohlen';

  @override
  String get name => 'Name';

  @override
  String get bizname => 'Firmenname';

  @override
  String get searchHere => 'Hier suchen';

  @override
  String get error => 'Fehler';

  @override
  String get success => 'Erfolg';

  @override
  String get actions => 'Aktionen';

  @override
  String get date => 'Datum';

  @override
  String get role => 'Rolle';

  @override
  String get registered => 'Registriert';

  @override
  String get fetchDataError => 'Beim Abrufen der Daten ist ein Fehler aufgetreten!';

  @override
  String get deleteItemError => 'Beim Löschen des Elements ist ein Fehler aufgetreten!';

  @override
  String get updateItemError => 'Beim Aktualisieren des Elements ist ein Fehler aufgetreten!';

  @override
  String get createItemError => 'Beim Erstellen des Elements ist ein Fehler aufgetreten!';

  @override
  String get deleteItem => 'Element löschen';

  @override
  String get deleteAsk => 'Sind Sie sicher, dass Sie dieses Element löschen möchten?';

  @override
  String get itemDeleted => 'Element gelöscht';

  @override
  String get deleteSuccess => 'Das Element wurde erfolgreich gelöscht';

  @override
  String get updateSuccess => 'Das Element wurde erfolgreich aktualisiert';

  @override
  String get createSuccess => 'Das Element wurde erfolgreich erstellt';

  @override
  String nFrontshop(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'home': 'Startseite',
        'store': 'Shop',
        'wishlist': 'Wunschliste',
        'profile': 'Profil',
        'search': 'Suche',
        'cart': 'Warenkorb',
        'checkout': 'Kasse',
        'checkoutAmount': 'Zur Kasse',
        'orders': 'Meine Bestellungen',
        'productDetails': 'Produktdetails',
        'reviews': 'Bewertungen',
        'reviewsAndRatings': 'Bewertungen & Rezensionen',
        'brands': 'Marken',
        'shops': 'Shops',
        'brandsAndShops': 'Marken und Shops',
        'categories': 'Kategorien',
        'popularCategories': 'Beliebte Kategorien',
        'allProducts': 'Alle Produkte',
        'featuredProducts': 'Empfohlene Produkte',
        'popularProducts': 'Beliebte Produkte',
        'specialOffer': 'Sonderangebot',
        'viewAll': 'Alle anzeigen',
        'addToCart': 'In den Warenkorb',
        'buyNow': 'Jetzt kaufen',
        'placeOrder': 'Bestellung aufgeben',
        'orderReview': 'Bestellübersicht',
        'orderSuccess': 'Erfolg! Ihre Bestellung wurde aufgegeben',
        'price': 'Preis',
        'stock': 'Bestand',
        'status': 'Status',
        'inStock': 'Auf Lager',
        'outOfStock': 'Nicht auf Lager',
        'description': 'Beschreibung',
        'attributes': 'Attribute',
        'variations': 'Variation',
        'colors': 'Farben',
        'size': 'Größe',
        'quantity': 'Menge',
        'subtotal': 'Zwischensumme',
        'total': 'Gesamtpreis',
        'shippingFee': 'Versandkosten',
        'taxFee': 'Steuergebühr',
        'paymentMethod': 'Zahlungsmethode',
        'billingAddress': 'Rechnungsadresse',
        'change': 'Ändern',
        'close': 'Schließen',
        'noDataFound': 'Keine Daten gefunden!',
        'youMightLike': 'Das könnte Ihnen gefallen',
        'featuredBrands': 'Empfohlene Marken',
        'apply': 'Anwenden',
        'clear': 'Löschen',
        'filter': 'Filter',
        'sortBy': 'Sortieren nach',
        'priceLowest': 'Preis: Aufsteigend',
        'priceHighest': 'Preis: Absteigend',
        'newest': 'Neueste',
        'popular': 'Beliebt',
        'rating': 'Bewertung',
        'ratingAndShare': 'Bewertung & Teilen',
        'share': 'Teilen',
        'writeReview': 'Bewertung schreiben',
        'submitReview': 'Bewertung absenden',
        'rateYourPurchases': 'Bewerten Sie Ihre Käufe',
        'ratingsFromVerifiedPurchases': 'Bewertungen und Rezensionen stammen von Personen, die dieses Produkt gekauft haben.',
        'noReviewsYet': 'Noch keine Bewertungen.',
        'alreadyReviewed': 'Sie haben dieses Produkt bereits bewertet.',
        'replyToReview': 'Auf Bewertung antworten',
        'writeYourReply': 'Schreiben Sie Ihre Antwort...',
        'shopRating': 'Shop-Bewertung',
        'lowStock': 'Geringer Bestand',
        'lowStockWarning': 'Nur noch #n auf Lager',
        'showMore': 'Mehr anzeigen',
        'showLess': 'Weniger anzeigen',
        'readMore': 'Mehr lesen',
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
        'title': 'Profil',
        'accountDetails': 'Kontodetails',
        'username': 'Benutzername',
        'email': 'E-Mail',
        'currency': 'Währung',
        'language': 'Sprache',
        'deleteAccount': 'Konto löschen',
        'editUsername': 'Benutzername bearbeiten',
        'save': 'Speichern',
        'usernameEmpty': 'Benutzername darf nicht leer sein',
        'selectCurrency': 'Währung auswählen',
        'selectLanguage': 'Sprache auswählen',
        'english': 'English',
        'french': 'Français',
        'de': 'Deutsch',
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
        'account': 'Konto',
        'myEasyriz': 'Mein Easyriz',
        'myAddresses': 'Meine Adressen',
        'myAddressesSub': 'Lieferadresse festlegen',
        'myCart': 'Mein Warenkorb',
        'myCartSub': 'Artikel im Warenkorb verwalten',
        'myOrders': 'Meine Bestellungen',
        'myOrdersSub': 'Bestellstatus und -verlauf verfolgen',
        'goToShop': 'Zu meinem Shop',
        'signIn': 'Anmelden',
        'signUp': 'Registrieren',
        'logout': 'Abmelden',
        'appVersion': 'App-Version',
        'build': 'Build',
        'preferences': 'Einstellungen',
        'biometricSignIn': 'Mit Biometrie anmelden',
        'biometricSignInSub': 'Fingerabdruck oder Face ID verwenden, um die App zu entsperren',
        'biometricConfirmEnable': 'Bestätigen, um biometrische Anmeldung zu aktivieren',
        'biometricUnlock': 'Mit Biometrie entsperren',
        'biometricUnlockPrompt': 'Verwenden Sie Ihre Biometrie, um EasyRiz zu entsperren',
        'biometricFailed': 'Biometrische Authentifizierung fehlgeschlagen',
        'signInWithPassword': 'Stattdessen mit Passwort anmelden',
        'welcomeBack': 'Willkommen zurück',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String noCurrencyProducts(String currency) {
    return 'Keine Produkte in $currency verfügbar. Ändern Sie Ihre Währung in den Profileinstellungen.';
  }

  @override
  String noCurrencyProductsIn(String context, String currency) {
    return 'Keine Produkte in $context in $currency.';
  }

  @override
  String get selectLanguage => 'Sprache auswählen';

  @override
  String get language => 'Sprache';

  @override
  String get homeAppbarTitle => 'Guter Tag zum Einkaufen?';

  @override
  String get homeAppbarSubTitle => 'Schaufensterbummel ist harmlos';

  @override
  String get searchProducts => 'Produkte suchen ...';

  @override
  String get searchBrands => 'Marken suchen ...';

  @override
  String get checkProductsByShop => 'Produkte nach Shop anzeigen';

  @override
  String get orDivider => 'oder';

  @override
  String get continueWithGoogle => 'Mit Google fortfahren';

  @override
  String get noAccount => 'Noch kein Konto? ';

  @override
  String get goToAppMenu => 'App-Menü';

  @override
  String get goToAppMenuPrefix => 'Gehe zu ';

  @override
  String get installAppBannerMessage => 'Get the EasyRiz app for a better experience';

  @override
  String get installAppBannerAction => 'Get the app';

  @override
  String get installAppBannerDismiss => 'Dismiss';
}
