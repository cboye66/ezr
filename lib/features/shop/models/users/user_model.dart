// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/formatters/formatter.dart';

class UserModel {

  String? id;
  String email;
  String username;
  String? lastName;
  String? firstName;
  String profilePicture;
  String phoneNumber;
  AppRole role;
  DateTime? createdAt;
  DateTime? updatedAt;

  UserModel({
    this.id,
    required this.email,
    required this.username,
    required this.profilePicture,
    required this.phoneNumber,
    this.firstName,
    this.lastName,
    this.role = AppRole.user,
    this.createdAt,
    this.updatedAt,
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
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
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
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  factory UserModel.fromSnapshot(Map<String, dynamic> data) {
    return UserModel(
      id: data['id'].toString(),
      email: data['email'],
      firstName: data['firstName'],
      username: data['username'],
      profilePicture: data['profilePicture'],
      lastName: data['lastName'],
      phoneNumber: data['phoneNumber'],
      role: data['role'],
      createdAt: data['createdAt'] != null ? DateTime.parse(data['createdAt']) : null,
      updatedAt: data['updatedAt'] != null ? DateTime.parse(data['updatedAt']) : null,
    );
  }
  
  String get fullName => '$firstName $lastName';

  String get formattedCreatedAt => EasyRFormatter.formatDate(createdAt);
  String get formattedUpdatedAt => EasyRFormatter.formatDate(updatedAt);

  String get formattedPhoneNumber => EasyRFormatter.formatPhoneNumber(phoneNumber);

  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(String source) => UserModel.fromSnapshot(json.decode(source) as Map<String, dynamic>);  
}
