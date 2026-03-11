import 'dart:io';

import 'package:easyriz/features/media/models/image_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MediaRepository extends GetxController {

  static MediaRepository get instance => Get.find();

  // Supabase storage
  final SupabaseClient supabaseClient = sl();

  Future<ImageModel> uploadImageFileInStorage({required Uint8List file8, required String folder, required String imageName, File? file}) async {
    try {
      final String fullPath = '${folder.substring(1)}/$imageName'; 

      if(kIsWeb) {
        await supabaseClient.storage.from('easyriz-bkt').uploadBinary(
          fullPath,
          file8,
          fileOptions: const FileOptions(
            upsert: true
          )
        );
      }else{
        await supabaseClient.storage.from('easyriz-bkt').upload(
          fullPath, 
          file!,
          fileOptions: const FileOptions(
            upsert: true
          )          
        );
      }

      final url = supabaseClient.storage.from('easyriz-bkt').getPublicUrl(fullPath);
      final metadata = await supabaseClient.storage.from('easyriz-bkt').info(fullPath);

      return ImageModel.fromMetadata(metadata, imageName, url, supabaseClient.auth.currentUser!.id, fullPath, folder);
    } catch(error) {
      EasyRLoggerHelper.error(error.toString());
      throw error.toString();
    }
  }

  Future<int> uploadImageFileInDatabase({required ImageModel iM}) async {
    try {
      final insertedRow = await supabaseClient.from('images_metadata').insert({
        'url': iM.url,
        'userId': supabaseClient.auth.currentUser!.id,
        'sizeBytes': iM.sizeBytes,
        'contentType': iM.contentType,
        'filename': iM.filename,
        'folder': iM.folder,
        'mediaCategory': iM.mediaCategory,
        'fullPath': iM.fullPath
      }).select('id');
      
      //get insert id and return
      return insertedRow.first['id'];
    } catch(error) {
      EasyRLoggerHelper.error(error.toString());
      throw error.toString();
    }
  }

  Future<List<ImageModel>> fetchImagesByMediaCategoryFromDb(MediaCategory category, int loadCount) async {
    try {
      
      List<ImageModel> categoryImageModels = [];

      // final categoryImages = await supabaseClient.from('images_metadata').select('*')
      // .eq('mediaCategory', category.name).limit(loadCount).order('createdAt', ascending: false).asStream().first;
      
      // categoryImages.map((image) => categoryImageModels.add(ImageModel.fromSnapshot(image)));


      final categoryImages = await supabaseClient.from('images_metadata').select('*')
      .eq('mediaCategory', category.name).limit(loadCount).order('createdAt', ascending: false).asStream();
      await for (final images in categoryImages) {
        images.forEach((image) => categoryImageModels.add(ImageModel.fromSnapshot(image)));
        // images.map((image) => categoryImageModels.add(ImageModel.fromSnapshot(image)));
      }

      return categoryImageModels;
    } catch(error) {
      EasyRLoggerHelper.error(error.toString());
      throw error.toString();
    }
  }

  Future<List<ImageModel>> fetchMoreImagesByMediaCategoryFromDb(MediaCategory category, int loadCount, DateTime lastFetchDate) async {
    try {
      
      List<ImageModel> categoryImageModels = [];

      // final categoryImages = await supabaseClient.from('images_metadata').select('*')
      // .eq('mediaCategory', category.name).gt('createdAt', lastFetchDate).limit(loadCount).order('createdAt', ascending: false).asStream().first;
      // categoryImages.map((image) => categoryImageModels.add(ImageModel.fromSnapshot(image)));

      final categoryImages = await supabaseClient.from('images_metadata').select('*')
      .eq('mediaCategory', category.name).lte('createdAt', lastFetchDate).limit(loadCount).order('createdAt', ascending: false).asStream();
      await for (final images in categoryImages) {
        images.forEach((image) => categoryImageModels.add(ImageModel.fromSnapshot(image)));
        // images.map((image) => categoryImageModels.add(ImageModel.fromSnapshot(image)));
      }

      return categoryImageModels;
    } catch(error) {
      EasyRLoggerHelper.error(error.toString());
      throw error.toString();
    }
  }

  Future<void> deleteFileFromStorage(ImageModel image) async {
    try {
      await supabaseClient.storage.from('easyriz-bkt').remove([image.fullPath!]);
      deleteFileFromDatabase(image);
    } on SocketException catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw e.message;
    } on PlatformException catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw e.message!;  
    } catch (error) {
      EasyRLoggerHelper.error(error.toString());
      throw error.toString();
    }
  }

    Future<void> deleteFileFromDatabase(ImageModel image) async {
    try {
      await supabaseClient.from('images_metadata').delete().eq('id', image.id);
    } on SocketException catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw e.message;
    } on PlatformException catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw e.message!;  
    } catch (error) {
      EasyRLoggerHelper.error(error.toString());
      throw error.toString();
    }
  } 

}
