import 'package:easyriz/utils/formatters/formatter.dart';

class AddressModel {
  String? id;
  final String userId;
  final String? name;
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
    required this.userId, 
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

  static AddressModel empty() => AddressModel(userId: '', name: '', phoneNumber: '', street: '', city: '', state: '', postalCode: '', country: '');
  
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'userId': userId,
      'phoneNumber': phoneNumber,
      'street': street ?? 'N/A',
      'city': city,
      'state': state,
      'postalCode': postalCode ?? 'N/A',
      'country': country,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  

  Map<String, dynamic> toMapWithId() {
    return {
      'id': id,
      'name': name,
      'userId': userId,
      'phoneNumber': phoneNumber,
      'street': street ?? 'N/A',
      'city': city,
      'state': state,
      'postalCode': postalCode ?? 'N/A',
      'country': country,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  factory AddressModel.fromSnapshot(Map<String, dynamic> data) {
    return AddressModel(
      id: data['id'].toString(),
      name: data['name'], 
      userId: data['userId'].toString(), 
      phoneNumber: data['phoneNumber'], 
      street: data['street'] ?? '', 
      city: data['city'], 
      state: data['state'], 
      postalCode: data['postalCode'] ?? '', 
      country: data['country'],
      selectedAddress: data['selectedAddress'] ?? false,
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