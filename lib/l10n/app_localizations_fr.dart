// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get helloWorld => 'Bonjour Monde';

  @override
  String get amount => 'montant';

  @override
  String get code404 => 'Où allons-nous à partir d\'ici ?';

  @override
  String get code404b => 'Comment avons-nous pu emménager dans un bâtiment inachevé?';

  @override
  String nSideBarItems(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'media': 'Médias',
        'categories': 'Catégories',
        'banners': 'Bannières',
        'products': 'Produits',
        'orders': 'Commandes',
        'brands': 'Marques',
        'customers': 'Utilisateurs',
        'settings': 'Paramètres',
        'profile': 'Profil',
        'logout': 'Déconnexion',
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
        '0': 'Aucune marques trouvée.',
        '1': 'Marque',
        'name': 'Nom de la marque',
        'create': 'Créer une marque',
        'select1': 'Sélectionner la marque',
        'select2': 'Sélectionner les marques',
        'new': 'Nouvelle marque',
        'update': 'Modifier la marque',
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
        '0': 'Aucune bannière trouvée.',
        '1': 'Bannière',
        'name': 'Nom de la bannière',
        'title': 'Titre de la bannière',
        'create': 'Créer une bannière',
        'select1': 'Sélectionner la bannière',
        'select2': 'Sélectionner les bannières',
        'new': 'Nouvelle bannière',
        'update': 'Modifier la bannière',
        'image': 'Image de la bannière',
        'url': 'URL cible',
        'active': 'Actif',
        'startDate': 'Date de début',
        'endDate': 'Date de fin',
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
        '0': 'Aucune catégorie  trouvée.',
        '1': 'Catégorie',
        'name': 'Nom de la catégorie',
        'create': 'Créer une catégorie',
        'select1': 'Sélectionner la catégorie',
        'select2': 'Sélectionner les catégories',
        'new': 'Nouvelle catégorie',
        'update': 'Modifier la catégorie',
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
        '0': 'Aucune commande trouvée.',
        '1': 'Commande',
        'number': 'Numéro de commande',
        'create': 'Créer une commande',
        'select1': 'Sélectionner la commande',
        'select2': 'Sélectionner les commandes',
        'new': 'Nouvelle commande',
        'update': 'Modifier la commande',
        'orderStatus': 'Statut de la commande',
        'orderDate': 'Date de commande',
        'orderTotal': 'Total de la commande',
        'customer': 'Client',
        'items': 'Articles',
        'pending': 'En attente',
        'processing': 'En traitement',
        'shipped': 'Expédié',
        'delivered': 'Livré',
        'cancelled': 'Annulé',
        'statusColumn': 'Statut',
        'ordersColumn': 'Commandes',
        'totalsColumn': 'Total',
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
        '0': 'Aucun client trouvé.',
        '1': 'Client',
        'name': 'Nom du client',
        'email': 'Courriel',
        'phone': 'Téléphone',
        'address': 'Adresse',
        'create': 'Créer un client',
        'select1': 'Sélectionner le client',
        'select2': 'Sélectionner les clients',
        'new': 'Nouveau client',
        'update': 'Modifier le client',
        'details': 'Détails du client',
        'contact': 'Coordonnées',
        'shipping': 'Adresse de livraison',
        'billing': 'Adresse de facturation',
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
        '0': 'Aucun produit trouvé.',
        '1': 'Produit',
        'name': 'Nom du produit',
        'title': 'Titre du produit',
        'description': 'Description',
        'price': 'Prix',
        'salePrice': 'Prix de vente',
        'stock': 'Stock',
        'sku': 'SKU',
        'create': 'Créer un produit',
        'select1': 'Sélectionner un produit',
        'select2': 'Sélectionner des produits',
        'new': 'Nouveau produit',
        'update': 'Mettre à jour le produit',
        'edit': 'Modifier le produit',
        'image': 'Image du produit',
        'images': 'Images du produit',
        'thumbnail': 'Miniature',
        'brand': 'Marque',
        'category': 'Catégorie',
        'categories': 'Catégories',
        'variations': 'Variations',
        'attributes': 'Attributs',
        'creating': 'Création du produit',
        'congratulations': 'Félicitations',
        'goToProducts': 'Aller aux produits',
        'removeVariations': 'Supprimer les variations',
        'generateVariations': 'Générer les variations',
        'generateVariationsMessage': 'Une fois les variations créées, vous ne pouvez plus ajouter d\'attributs. Pour ajouter plus d\'attributs, vous devez supprimer l\'un des attributs.',
        'generate': 'Générer',
        'thumbnailImage': 'Image miniature',
        'additionalImages': 'Images supplémentaires',
        'sold': 'Vendu',
        'productDate': 'Date',
        'actions': 'Actions',
        'stockPricing': 'Stock et tarification',
        'allImages': 'Toutes les images du produit',
        'basicInformation': 'Informations de base',
        'productTitle': 'Titre du produit',
        'productDescription': 'Description du produit',
        'addProductDescription': 'Ajoutez la description de votre produit ici...',
        'productThumbnail': 'Miniature du produit',
        'addThumbnail': 'Ajouter une miniature',
        'updateThumbnail': 'Mettre à jour la miniature',
        'productType': 'Type de produit',
        'single': 'Simple',
        'variable': 'Variable',
        'selectCategories': 'Sélectionner des catégories',
        'productVariations': 'Variations du produit',
        'noVariations': 'Il n\'y a aucune variation ajoutée pour ce produit',
        'visibility': 'Visibilité',
        'discard': 'Annuler',
        'saveChanges': 'Enregistrer les modifications',
        'selectBrand': 'Veuillez sélectionner une marque pour ce produit',
        'selectThumbnail': 'Veuillez ajouter une image miniature pour ce produit',
        'variationDataError': 'Veuillez vérifier vos données de variation — certains champs sont invalides',
        'variationRowError': 'La variation #n contient des données invalides ou manquantes',
        'productDataAndVariations': 'Données, attributs et variantes du produit',
        'productCategories': 'Catégories de produit',
        'uploadingProduct': 'Veuillez patienter, votre produit est en cours de chargement…',
        'updatingProduct': 'Veuillez patienter, votre produit est en cours de mise à jour…',
        'productCreated': 'Votre produit a été créé avec succès !',
        'productUpdated': 'Votre produit a été mis à jour avec succès !',
        'unsavedAttributeWarning': 'Vous avez du texte d\'attribut non enregistré. Veuillez appuyer sur Ajouter ou effacer le champ avant de soumettre.',
        'selectCategory': 'Veuillez sélectionner au moins une catégorie pour ce produit',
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
        '0': 'Aucun média trouvé.',
        '1': 'Média',
        'upload': 'Télécharger un média',
        'selectMedia': 'Sélectionner un média',
        'folder': 'Dossier',
        'file': 'Fichier',
        'image': 'Image',
        'video': 'Vidéo',
        'document': 'Document',
        'selectImages': 'Sélectionner des images',
        'uploadImages': 'Télécharger des images',
        'selectFolder': 'Sélectionner le dossier',
        'selectFolderMessage': 'Veuillez sélectionner le dossier pour télécharger les images',
        'uploadConfirm': 'Êtes-vous sûr de vouloir télécharger toutes les images?',
        'uploading': 'Téléchargement des images',
        'uploadingMessage': 'Veuillez patienter, vos images sont en cours de téléchargement...',
        'deleteConfirm': 'Êtes-vous sûr de vouloir supprimer cette image?',
        'uploadError': 'Une erreur s\'est produite lors du téléchargement de vos images',
        'dragDrop': 'Glisser-déposer les images ici',
        'addImages': 'Ajouter des images',
        'loadError': 'Erreur lors du chargement des images depuis la base de données',
        'deleteSuccess': 'Image supprimée avec succès du stockage',
        'deleteError': 'La suppression de l\'image a échoué',
        'selectImageSource': 'Sélectionner la source',
        'takePhoto': 'Prendre une photo',
        'fromGallery': 'Choisir depuis la galerie',
        'mediaLibrary': 'Bibliothèque de médias',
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
        '0': 'Aucun paramètre trouvé',
        '1': 'Paramètre',
        'all': 'Paramètres de la boutique',
        'free': 'Seuil de livraison gratuite',
        'tax': 'Taux de taxe',
        'shipping': 'Frais de livraison',
        'shopActive': 'Boutique active',
        'shopInactive': 'Boutique inactive',
        'shopActiveDescription': 'Lorsque inactive, la boutique et les produits sont masqués aux clients.',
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
        '0': 'Aucun profil trouvé',
        '1': 'Profil',
        'uname': 'Utilisateur',
        'status': 'Statut',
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
        'salesTotal': 'Total des Ventes',
        'averageSales': 'Valeur Moyenne des Commandes',
        'totalOrders': 'Total des Commandes',
        'activeProducts': 'Produits Actifs',
        'visitors': 'Visiteurs',
        'sinceLastMonth': 'Depuis le mois dernier',
        'noData': '--',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String get create => 'Créer';

  @override
  String get cancel => 'Annuler';

  @override
  String get confirm => 'Confirmer';

  @override
  String get save => 'Enregistrer';

  @override
  String get update => 'Modifier';

  @override
  String get featured => 'À la une';

  @override
  String get name => 'Nom';

  @override
  String get bizname => 'Nom de la boutique';

  @override
  String get searchHere => 'Rechercher ici';

  @override
  String get error => 'Erreur';

  @override
  String get success => 'Succès';

  @override
  String get actions => 'Actions';

  @override
  String get date => 'Date';

  @override
  String get role => 'Rôle';

  @override
  String get registered => 'Inscrit';

  @override
  String get fetchDataError => 'Une erreur s\'est produite lors de la récupération des données';

  @override
  String get deleteItemError => 'Une erreur s\'est produite lors de la suppression de l\'élément';

  @override
  String get updateItemError => 'Une erreur s\'est produite lors de la mise à jour de l\'élément';

  @override
  String get createItemError => 'Une erreur s\'est produite lors de la création de l\'élément';

  @override
  String get deleteItem => 'Supprimer élément';

  @override
  String get deleteAsk => 'Êtes-vous sûr de vouloir supprimer cet élément?';

  @override
  String get itemDeleted => 'Élément supprimé';

  @override
  String get deleteSuccess => 'L\'élément a été supprimé avec succès.';

  @override
  String get updateSuccess => 'L\'élément mis à jour avec succès.';

  @override
  String get createSuccess => 'L\'élément créé avec succès.';

  @override
  String nFrontshop(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        'home': 'Accueil',
        'store': 'Boutique',
        'wishlist': 'Liste de souhaits',
        'profile': 'Profil',
        'search': 'Rechercher',
        'cart': 'Panier',
        'checkout': 'Commander',
        'checkoutAmount': 'Commander',
        'orders': 'Mes commandes',
        'productDetails': 'Détails du produit',
        'reviews': 'Avis',
        'reviewsAndRatings': 'Avis et notes',
        'brands': 'Marques',
        'shops': 'Boutiques',
        'brandsAndShops': 'Marques et boutiques',
        'categories': 'Catégories',
        'popularCategories': 'Catégories populaires',
        'allProducts': 'Tous les produits',
        'featuredProducts': 'Produits en vedette',
        'popularProducts': 'Produits populaires',
        'specialOffer': 'Offre spéciale',
        'viewAll': 'Voir tout',
        'addToCart': 'Ajouter au panier',
        'buyNow': 'Acheter maintenant',
        'placeOrder': 'Passer la commande',
        'orderReview': 'Révision de la commande',
        'orderSuccess': 'Succès! Votre commande a été passée',
        'price': 'Prix',
        'stock': 'Stock',
        'status': 'Statut',
        'inStock': 'En stock',
        'outOfStock': 'Rupture de stock',
        'description': 'Description',
        'attributes': 'Attributs',
        'variations': 'Variation',
        'colors': 'Couleurs',
        'size': 'Taille',
        'quantity': 'Quantité',
        'subtotal': 'Sous-total',
        'total': 'Prix total',
        'shippingFee': 'Frais de livraison',
        'taxFee': 'Taxe',
        'paymentMethod': 'Mode de paiement',
        'billingAddress': 'Adresse de facturation',
        'change': 'Modifier',
        'close': 'Fermer',
        'noDataFound': 'Aucune donnée trouvée!',
        'youMightLike': 'Vous aimerez peut-être',
        'featuredBrands': 'Marques en vedette',
        'apply': 'Appliquer',
        'clear': 'Effacer',
        'filter': 'Filtrer',
        'sortBy': 'Trier par',
        'priceLowest': 'Prix: Croissant',
        'priceHighest': 'Prix: Décroissant',
        'newest': 'Plus récent',
        'popular': 'Populaire',
        'rating': 'Note',
        'ratingAndShare': 'Note et Partage',
        'share': 'Partager',
        'writeReview': 'Écrire un avis',
        'submitReview': 'Soumettre l\'avis',
        'rateYourPurchases': 'Évaluez vos achats',
        'ratingsFromVerifiedPurchases': 'Les avis et notes proviennent de personnes qui ont acheté ce produit.',
        'noReviewsYet': 'Aucun avis pour le moment.',
        'alreadyReviewed': 'Vous avez déjà évalué ce produit.',
        'replyToReview': 'Répondre à l\'avis',
        'writeYourReply': 'Écrivez votre réponse...',
        'shopRating': 'Note de la boutique',
        'lowStock': 'Stock faible',
        'lowStockWarning': 'Seulement #n en stock',
        'showMore': 'Afficher plus',
        'showLess': 'Afficher moins',
        'readMore': 'Lire plus',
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
        'accountDetails': 'Détails du compte',
        'username': 'Nom d\'utilisateur',
        'email': 'Email',
        'currency': 'Devise',
        'language': 'Langue',
        'deleteAccount': 'Supprimer le compte',
        'editUsername': 'Modifier le nom',
        'save': 'Enregistrer',
        'usernameEmpty': 'Le nom d\'utilisateur ne peut pas être vide',
        'selectCurrency': 'Sélectionner la devise',
        'selectLanguage': 'Sélectionner la langue',
        'english': 'English',
        'french': 'Français',
        'af': 'Afrikaans',
        'sw': 'Kiswahili',
        'es': 'Español',
        'de': 'Deutsch',
        'ha': 'Hausa',
        'ig': 'Igbo',
        'yo': 'Yorùbá',
        'zu': 'isiZulu',
        'xh': 'isiXhosa',
        'sn': 'chiShona',
        'so': 'Soomaali',
        'rw': 'Kinyarwanda',
        'ln': 'Lingála',
        'lns': 'Lamnso\'',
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
        'myEasyriz': 'Mon Easyriz',
        'myAddresses': 'Mes adresses',
        'myAddressesSub': 'Définir l\'adresse de livraison',
        'myCart': 'Mon panier',
        'myCartSub': 'Gérer les articles dans le panier',
        'myOrders': 'Mes commandes',
        'myOrdersSub': 'Suivre vos commandes',
        'goToShop': 'Aller à ma boutique',
        'signIn': 'Se connecter',
        'signUp': 'S\'inscrire',
        'logout': 'Se déconnecter',
        'appVersion': 'Version de l\'app',
        'build': 'Build',
        'preferences': 'Préférences',
        'biometricSignIn': 'Se connecter avec la biométrie',
        'biometricSignInSub': 'Utiliser l\'empreinte digitale ou Face ID pour déverrouiller l\'application',
        'biometricConfirmEnable': 'Confirmer pour activer la connexion biométrique',
        'biometricUnlock': 'Déverrouiller avec la biométrie',
        'biometricUnlockPrompt': 'Utilisez votre biométrie pour déverrouiller EasyRiz',
        'biometricFailed': 'Échec de l\'authentification biométrique',
        'signInWithPassword': 'Se connecter avec le mot de passe',
        'welcomeBack': 'Bon retour',
        'other': '$value',
      },
    );
    return '$_temp0';
  }

  @override
  String noCurrencyProducts(String currency) {
    return 'Aucun produit disponible en $currency. Modifiez votre devise dans les paramètres du profil.';
  }

  @override
  String noCurrencyProductsIn(String context, String currency) {
    return 'Aucun produit dans $context en $currency.';
  }

  @override
  String get selectLanguage => 'Sélectionner la langue';

  @override
  String get language => 'Langue';

  @override
  String get homeAppbarTitle => 'Bonne journée pour faire du shopping ?';

  @override
  String get homeAppbarSubTitle => 'Le lèche-vitrine est inoffensif';

  @override
  String get searchProducts => 'Rechercher des produits ...';

  @override
  String get searchBrands => 'Rechercher des marques ...';

  @override
  String get checkProductsByShop => 'Consulter les produits par boutique';

  @override
  String get orDivider => 'ou';

  @override
  String get continueWithGoogle => 'Continuer avec Google';

  @override
  String get noAccount => 'Pas de compte ? ';

  @override
  String get goToAppMenu => 'Menu de l\'app';

  @override
  String get goToAppMenuPrefix => 'Aller au ';

  @override
  String get installAppBannerMessage => 'Téléchargez l\'application EasyRiz pour une meilleure expérience';

  @override
  String get installAppBannerAction => 'Installer';

  @override
  String get installAppBannerDismiss => 'Fermer';
}
