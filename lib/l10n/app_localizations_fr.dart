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
        'customers': 'Clients',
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
}
