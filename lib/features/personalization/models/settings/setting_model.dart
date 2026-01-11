// ignore_for_file: public_member_api_docs, sort_constructors_first
class SettingsModel {
  final String? id;
  final String userId;
  double taxRate;
  double shippingCost;
  double? freeShippingThreshold;
  String businessName;
  String? businessLogo;


  SettingsModel({
    this.id,
    required this.userId,
    this.taxRate = 0.0,
    this.shippingCost = 0.0,
    this.freeShippingThreshold,
    this.businessName = '',
    this.businessLogo = '',
  });

  Map<String, dynamic> toMap(){
    return {
      'userId': userId,
      'taxRate': taxRate, 
      'shippingCost': shippingCost,
      'freeShippingThreshold': freeShippingThreshold,
      'businessName': businessName,
      'businessLogo': businessLogo 
    };
  }

  Map<String, dynamic> toMapWithId(){
    return {
      'id': id ?? '',
      'userId': userId,
      'taxRate': taxRate, 
      'shippingCost': shippingCost,
      'freeShippingThreshold': freeShippingThreshold,
      'businessName': businessName,
      'businessLogo': businessLogo 
    };
  }

  factory SettingsModel.fromSnapshot(Map<String, dynamic> data) {
    return SettingsModel(
      id: data['id'].toString(),
      userId: data['userId'],
      taxRate: double.parse((data['taxRate'] ?? 0.0).toString()),
      shippingCost: double.parse((data['shippingCost'] ?? 0.0).toString()),
      freeShippingThreshold: double.parse((data['freeShippingThreshold'] ?? 0.0).toString()),
      businessName: data['businessName'] ?? '',
      businessLogo: data['businessLogo']
    );    
  }

}
