import 'package:easyriz/features/auth/data/models/user_model.dart';
import 'package:easyriz/utils/exceptions/server_exception.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class AuthRemoteDataSource {
  Session? get currentUserSession;

  Future<UserModel> signingUp({
    required String username,
    required String email,
    required String password,
  });

  Future<UserModel> signingIn({
    required String email,
    required String password,
  });

  Future<UserModel> otpVerify({
    required String email,
    required String otpCode,
  });

  Future<void> signingOut();

  Future<UserModel?> getCurrentUserData();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient supabaseClient;
  AuthRemoteDataSourceImpl(this.supabaseClient);

  @override
  Session? get currentUserSession => supabaseClient.auth.currentSession;

  @override
  Future<UserModel> signingUp ({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabaseClient.auth.signUp( // signUp(
        password: password, 
        email: email,
        data: {
          'username': username,
        }
      );
      //final response = await supabaseClient.auth.resend(type: OtpType.email)
      //return response.session!.accessToken;
      
      if(response.user == null) {
        throw const ServerException("User is empty");
      }
      return UserModel.fromJson(response.user!.toJson());
    } on AuthException catch (e) {
      print(e.toString());
      if(e.statusCode == "422") {
        throw const ServerException("This user already exist. Please login.");
      }
      throw ServerException(e.message);
    } catch (e) {
      print(e.toString());
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> signingIn ({
    required String email,
    required String password,
  }) async {
    try {
    
      final response = await supabaseClient.auth.signInWithPassword(
        password: password, 
        email: email,
      );
     
      if(response.user == null) {
        throw const ServerException("User is empty");
      }
      return UserModel.fromJson(response.user!.toJson());
    } on AuthException catch (e) {
      // Also alternative
      // if(e.statusCode == "400") {
      //   throw const ServerException("This user already exist. Please login.");
      // }
      throw ServerException(e.message);      
    } catch(e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> otpVerify ({
    required String email,
    required String otpCode,
  }) async {
    try {
    
      final response = await supabaseClient.auth.verifyOTP(
        email: email,
        token: otpCode,
        type: OtpType.email
      );
      // final response = await supabaseClient.auth.signInWithPassword(
      //   opt: otpCode, 
      //   email: email,
      // );
     
      if(response.user == null) {
        throw const ServerException("User is empty");
      }
      return UserModel.fromJson(response.user!.toJson());
    } on AuthException catch (e) {
      // Also alternative
      // if(e.statusCode == "400") {
      //   throw const ServerException("This user already exist. Please login.");
      // }
      throw ServerException(e.message);      
    } catch(e) {
      throw ServerException(e.toString());
    }
  }  

  @override
  Future<void> signingOut () async {
    try {
      supabaseClient.auth.signOut();
    } catch(e) {
      throw ServerException(e.toString());
    }
  }
  
  @override
  Future<UserModel?> getCurrentUserData() async {
    try {
      if(currentUserSession != null) {
        final userData = await supabaseClient.from("profiles").select().eq("id", currentUserSession!.user.id);
        return UserModel.fromJson(userData.first).copyWith(email: currentUserSession!.user.email);
      }
      return null;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
  
}