// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:easyriz/utils/constants/currencies.dart';

class ProfilesModel {
  final String? id;
  final String userId;
  String? username;
  String? profileImage;
  String? statusMessage;
  String preferredCurrency;
  String preferredLanguage;

  ProfilesModel({
    this.id,
    required this.userId,
    this.username,
    this.profileImage,
    this.statusMessage,
    this.preferredCurrency = EasyRCurrencies.defaultCurrency,
    this.preferredLanguage = 'en',
  });

  Map<String, dynamic> toMap(){
    return {
      'userId': userId,
      'username': username,
      'profileImage': profileImage,
      'statusMessage': statusMessage,
      'preferredCurrency': preferredCurrency,
      'preferredLanguage': preferredLanguage,
    };
  }

  Map<String, dynamic> toMapWithId(){
    return {
      'id': id ?? '',
      'userId': userId,
      'username': username,
      'profileImage': profileImage,
      'statusMessage': statusMessage,
      'preferredCurrency': preferredCurrency,
      'preferredLanguage': preferredLanguage,
    };
  }

  factory ProfilesModel.fromSnapshot(Map<String, dynamic> data) {
    return ProfilesModel(
      id: data['id'].toString(),
      userId: data['userId'],
      username: data['username'],
      profileImage: data['profileImage'],
      statusMessage: data['statusMessage'],
      preferredCurrency: data['preferredCurrency'] ?? EasyRCurrencies.defaultCurrency,
      preferredLanguage: data['preferredLanguage'] ?? 'en',
    );
  }

}
