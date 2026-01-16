import 'dart:io';

import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:flutter_dropzone/flutter_dropzone.dart';
import 'dart:typed_data';

import 'package:supabase_flutter/supabase_flutter.dart';

class ImageModel {

  String id;
  final String url;
  final String folder;
  final String userId;
  final int? sizeBytes;
  String mediaCategory;
  final String filename;
  final String? fullPath;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? contentType;

  final File? file;
  final DropzoneFileInterface? fileDI;
  final RxBool isSelected = false.obs;
  final Uint8List? localImageToDisplay;

  ImageModel({this.id = '', required this.userId, required this.url, required this.folder, this.sizeBytes, required this.filename, this.fullPath, this.createdAt, this.updatedAt, this.contentType, this.file, this.fileDI, this.localImageToDisplay, this.mediaCategory = ''});

  static ImageModel empty() => ImageModel(url: '', userId: '', folder: '', filename: '');
  
  String get createdAtFormatted => EasyRHelperFunctions.getFormattedDate(createdAt!);
  String get updatedAtFormatted => EasyRHelperFunctions.getFormattedDate(updatedAt!);

  Map<String, dynamic> toJson() {
    return {
      'url' : url,
      'folder': folder,
      'userId': userId,
      'sizeBytes': sizeBytes,
      'mediaCategory': mediaCategory,
      'filename': filename,
      'fullPath': fullPath,
      'createdAt': createdAt?.toUtc(),
      'contentType': contentType,
    };
  }

  factory ImageModel.fromSnapshot(Map<String, dynamic> data) {
    return ImageModel(
      id: data['id'].toString(),
      url: data['url'] ?? '',
      folder: data['folder'],
      userId: data['userId'],
      sizeBytes: data['sizeBytes'] ?? 0,
      mediaCategory: data['mediaCategory'],
      filename: data['filename'],
      fullPath: data['fullPath'],
      createdAt: data.containsKey('createdAt') ? DateTime.parse(data['createdAt']) : null,
      //updatedAt: data.containsKey('updatedAt') ? DateTime.parse(data['updatedAt']) : DateTime.parse(data['createdAt']),
      contentType: data['contentType'] ?? '',
    );
  }

  factory ImageModel.fromMetadata(FileObjectV2 metadata, imageName, url, userId, fullPath, folder) {
    return ImageModel(url: url, userId: userId, folder: folder, filename: imageName, fullPath: fullPath, sizeBytes: metadata.size , contentType: metadata.contentType);
  }
}
