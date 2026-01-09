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
        '0': 'Aucune marques',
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
  String nCategories(String value) {
    String _temp0 = intl.Intl.selectLogic(
      value,
      {
        '0': 'Aucune catégorie',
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
  String get create => 'Créer';

  @override
  String get save => 'Enregistrer';

  @override
  String get update => 'Modifier';

  @override
  String get featured => 'À la une';

  @override
  String get name => 'Nom';

  @override
  String get searchHere => 'Rechercher ici';
}
