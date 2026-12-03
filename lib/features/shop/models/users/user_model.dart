// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:easyriz/features/shop/models/orders/address_model.dart';
import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/formatters/formatter.dart';

class UserModel {

  String? id;
  String email;
  String username;
  String? lastName;
  String? firstName;
  String? profilePicture;
  String phoneNumber;
  AppRole role;
  /// Role in the settings/shop system (admin, editor, viewer).
  UserRole userRole;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<OrderModel>? orders;
  List<AddressModel>? addresses;

  UserModel({
    this.id,
    required this.email,
    required this.username,
    this.profilePicture,
    required this.phoneNumber,
    this.firstName,
    this.lastName,
    this.role = AppRole.user,
    this.userRole = UserRole.viewer,
    this.createdAt,
    this.updatedAt,
    this.orders,
    this.addresses
  });

  static UserModel empty() => UserModel(id: '', email: '', username: '', profilePicture: '', phoneNumber: '');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'username': username,
      'profilePicture': profilePicture,
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'phoneNumber': phoneNumber,
      'role': role.name.toString(),
      'userRole': userRole.name,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'orders': orders != null ? orders!.map((e) => e.toMap()).toList() : [],
      'address': addresses != null ? addresses!.map((e) => e.toMap()).toList() : [],
    };
  }

  Map<String, dynamic> toMapWithId() {
    return <String, dynamic>{
      'id': id?.toString(),
      'username': username,
      'profilePicture': profilePicture,
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'phoneNumber': phoneNumber,
      'role': role.name.toString(),
      'userRole': userRole.name,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'orders': orders != null ? orders!.map((e) => e.toMap()).toList() : [],
      'address': addresses != null ? addresses!.map((e) => e.toMap()).toList() : [],
    };
  }

  factory UserModel.fromSnapshot(Map<String, dynamic> data) {

    List<OrderModel> uOrders = [];
    List<AddressModel> uAddresses = [];

    if (data['orders'] != null) {
      for (final item in (data['orders'] as List)) { uOrders.add(OrderModel.fromSnapshot(json.decode(item))); }
    }
    if (data['addresses'] != null) {
      for (final item in (data['addresses'] as List)) { uAddresses.add(AddressModel.fromSnapshot(json.decode(item))); }
    }

    return UserModel(
      id: data['id'].toString(),
      email: data['email'] ?? '',
      firstName: data['firstName'],
      username: data['username'] ?? '',
      profilePicture: data['profilePicture'],
      lastName: data['lastName'],
      phoneNumber: data['phoneNumber'] ?? '',
      role: data['role'] == AppRole.admin.name.toString() ? AppRole.admin : AppRole.user,
      userRole: UserRole.fromString(data['userRole'] as String?),
      createdAt: data['createdAt'] != null ? DateTime.parse(data['createdAt']) : null,
      updatedAt: data['updatedAt'] != null ? DateTime.parse(data['updatedAt']) : null,

      orders: uOrders,
      addresses: uAddresses,
    );
  }
  
  String get fullName {
    final first = (firstName ?? '').trim();
    final last = (lastName ?? '').trim();
    if (first.isEmpty && last.isEmpty) return username;
    return '$first $last'.trim();
  }

  String get formattedCreatedAt => EasyRFormatter.formatDate(createdAt);
  String get formattedUpdatedAt => EasyRFormatter.formatDate(updatedAt);

  String get formattedPhoneNumber => EasyRFormatter.formatPhoneNumber(phoneNumber);

  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(String source) => UserModel.fromSnapshot(json.decode(source) as Map<String, dynamic>);  
}
