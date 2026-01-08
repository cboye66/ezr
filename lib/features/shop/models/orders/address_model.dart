import 'package:easyriz/utils/formatters/formatter.dart';

class AddressModel {
  final String? id;
  final String name;
  final String phoneNumber;
  final String street;
  final String city;
  final String state;
  final String postalCode;
  final String country;
  bool selectedAddress;
  final DateTime? createdAt;

  AddressModel({
    this.id, 
    required this.name, 
    required this.phoneNumber, 
    required this.street, 
    required this.city, 
    required this.state, 
    required this.postalCode, 
    required this.country, 
    this.selectedAddress = true, 
    this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phoneNumber': phoneNumber,
      'street': street,
      'city': city,
      'state': state,
      'zipCode': postalCode,
      'country': country,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  factory AddressModel.fromSnapshot(Map<String, dynamic> data) {
    return AddressModel(
      id: data['id'].toString(),
      name: data['name'], 
      phoneNumber: data['phoneNumber'], 
      street: data['street'], 
      city: data['city'], 
      state: data['state'], 
      postalCode: data['postalCode'], 
      country: data['country'],
      selectedAddress: data['selectedAddress'],
      createdAt: data['createdAt'] != null ? DateTime.parse(data['createdAt']) : null,
    );
  }
  
  String get formattedCreatedAt => EasyRFormatter.formatDate(createdAt);
  //String get formattedUpdatedAt => EasyRFormatter.formatDate(updatedAt);

  @override
  String toString() {
    return '$street, $city, $state, $postalCode, $country';
  } 
}