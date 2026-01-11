// ignore_for_file: public_member_api_docs, sort_constructors_first
class ProfilesModel {
  final String? id;
  final String userId;
  String? username;
  String? profileImage;
  String? statusMessage;


  ProfilesModel({
    this.id,
    required this.userId,
    this.username,
    this.profileImage,
    this.statusMessage,
  });

  Map<String, dynamic> toMap(){
    return {
      'userId': userId,
      'username': username, 
      'profileImage': profileImage,
      'statusMessage': statusMessage
    };
  }

  Map<String, dynamic> toMapWithId(){
    return {
      'id': id ?? '',
      'userId': userId,
      'username': username, 
      'profileImage': profileImage,
      'statusMessage': statusMessage
    };
  }

  factory ProfilesModel.fromSnapshot(Map<String, dynamic> data) {
    return ProfilesModel(
      id: data['id'].toString(),
      userId: data['userId'],
      username: data['username'],
      profileImage: data['profileImage'],
      statusMessage: data['statusMessage']
    );    
  }

}
