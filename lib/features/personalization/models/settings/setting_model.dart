// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:easyriz/utils/constants/currencies.dart';

class SettingsModel {
  final String? id;
  final String userId;
  String? userRole;
  double taxRate;
  double shippingCost;
  double? freeShippingThreshold;
  String businessName;
  String deliveryLocations;
  String? businessLogo;
  String currency;
  bool isActive;

  SettingsModel({
    this.id,
    required this.userId,
    this.taxRate = 0.0,
    this.shippingCost = 0.0,
    this.freeShippingThreshold,
    this.businessName = '',
    this.deliveryLocations = '',
    this.userRole = '',
    this.businessLogo = '',
    this.currency = EasyRCurrencies.defaultCurrency,
    this.isActive = true,
  });
  //static SettingsModel empty() => SettingsModel(userId: '', taxRate: 0.0, shippingCost: 0.0,  businessName: '', deliveryLocations: '', businessLogo: '');

  Map<String, dynamic> toMap(){
    return {
      'userId': userId,
      'userRole': userRole,
      'taxRate': taxRate,
      'shippingCost': shippingCost,
      'freeShippingThreshold': freeShippingThreshold,
      'businessName': businessName,
      'deliveryLocations': deliveryLocations,
      'businessLogo': businessLogo,
      'currency': currency,
      'isActive': isActive,
    };
  }

  Map<String, dynamic> toMapWithId(){
    return {
      'id': id ?? '',
      'userId': userId,
      'userRole': userRole,
      'taxRate': taxRate,
      'shippingCost': shippingCost,
      'freeShippingThreshold': freeShippingThreshold,
      'businessName': businessName,
      'deliveryLocations': deliveryLocations,
      'businessLogo': businessLogo,
      'currency': currency,
      'isActive': isActive,
    };
  }

  factory SettingsModel.fromSnapshot(Map<String, dynamic> data) {
    return SettingsModel(
      id: data['id'].toString(),
      userId: data['userId'],
      userRole: data['userRole'],
      taxRate: double.parse((data['taxRate'] ?? 0.0).toString()),
      shippingCost: double.parse((data['shippingCost'] ?? 0.0).toString()),
      freeShippingThreshold: double.parse((data['freeShippingThreshold'] ?? 0.0).toString()),
      businessName: data['businessName'] ?? '',
      deliveryLocations: data['deliveryLocations'] ?? '',
      businessLogo: data['businessLogo'],
      currency: data['currency'] ?? EasyRCurrencies.defaultCurrency,
      isActive: data['isActive'] as bool? ?? true,
    );
  }

}
