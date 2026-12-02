import 'package:easyriz/common/core/entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({required super.id, required super.email, required super.username});
  
  factory UserModel.fromJson(Map<String, dynamic> map) {
    return UserModel(id: map['userId'] ?? map['id'] ?? '', email: map['email'] ?? '', username: map['username'] ?? '');
  }

  UserModel copyWith({String? id, String? email, String? username}) {
    return UserModel(
      id: id ?? this.id, 
      email: email ?? this.email,
      username: username ?? this.username
    );
  }
}