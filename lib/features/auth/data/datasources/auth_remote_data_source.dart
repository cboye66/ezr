import 'dart:async';

import 'package:easyriz/features/auth/data/models/user_model.dart';
import 'package:easyriz/utils/exceptions/server_exception.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:google_sign_in/google_sign_in.dart';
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

  Future<UserModel> signingInWithGoogle();

  Future<UserModel> otpVerifySignup({
    required String email,
    required String otpCode,
  });

  Future<UserModel> otpVerifyForgotPassword({
    required String email,
    required String otpCode,
  });

  Future<void> forgotPassword({
    required String email
  });

  Future<UserModel> updatePassword({
    required String password
  });

  Future<void> signingOut();

  Future<void> deleteAccount();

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
      EasyRLoggerHelper.error('Repo signup failed: $e.toString()');
      if(e.statusCode == "422") {
        throw const ServerException("This user already exist. Please login.");
      }

      throw ServerException(e.message);
    } catch (e) {
      EasyRLoggerHelper.error('Repo signup failed with : $e.toString()');
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> signingInWithGoogle() async {
    if (kIsWeb) {
      // On web, use Supabase OAuth redirect — the browser navigates away
      // immediately so this future never resolves. The app restarts after
      // the callback URL and re-establishes the session via onAuthStateChange.
      await supabaseClient.auth.signInWithOAuth(OAuthProvider.google);
      return Completer<UserModel>().future; // never reached
    }
    try {
      final googleUser = await GoogleSignIn.instance.authenticate();
      final googleAuth = googleUser.authentication;
      final idToken = googleAuth.idToken;
      if (idToken == null) {
        throw const ServerException('No ID token received from Google');
      }
      await supabaseClient.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: idToken,
      );
      final user = await getCurrentUserData();
      if (user == null) throw const ServerException('User data not found after Google sign-in');
      return user;
    } on AuthException catch (e) {
      EasyRLoggerHelper.error('Google sign-in failed with auth error: $e');
      throw ServerException(e.message);
    } catch (e) {
      EasyRLoggerHelper.error('Google sign-in failed: $e');
      if (e is ServerException) rethrow;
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
      if(e.statusCode == "400") {
        EasyRLoggerHelper.error('Repo signin failed with auth 400 error: $e.toString()');
        rethrow;
      } else {
        EasyRLoggerHelper.error('Repo signin failed with auth error: $e.toString()');
        throw ServerException(e.message);
      }      
    } catch(e) {
      EasyRLoggerHelper.error('Repo sign in failed with generic error: $e.toString()');
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> otpVerifySignup ({
    required String email,
    required String otpCode,
  }) async {
    try {
    
      final response = await supabaseClient.auth.verifyOTP(
        email: email,
        token: otpCode,
        type: OtpType.signup
      );
      // final response = await supabaseClient.auth.signInWithPassword(
      //   opt: otpCode, 
      //   email: email,
      // );
     
      if(response.user == null) {
        EasyRLoggerHelper.error('Repo otp verification failed with empty user');
        throw const ServerException("User is empty");
      }
      return UserModel.fromJson(response.user!.toJson());
    } on AuthException catch (e) {
      EasyRLoggerHelper.error('Repo otp verification failed with auth error: $e.toString()');
      // Also alternative
      // if(e.statusCode == "400") {
      //   throw const ServerException("This user already exist. Please login.");
      // }
      throw ServerException(e.message);      
    } catch(e) {
      EasyRLoggerHelper.error('Repo otp verification failed with generic error: $e.toString()');
      throw ServerException(e.toString());
    }
  }


  @override
  Future<UserModel> otpVerifyForgotPassword ({
    required String email,
    required String otpCode,
  }) async {
    try {
    
      final response = await supabaseClient.auth.verifyOTP(
        email: email,
        token: otpCode,
        type: OtpType.recovery
      );
      // final response = await supabaseClient.auth.signInWithPassword(
      //   opt: otpCode, 
      //   email: email,
      // );
     
      if(response.user == null) {
        EasyRLoggerHelper.error('Repo otp verification failed with empty user');
        throw const ServerException("User is empty");
      }
      return UserModel.fromJson(response.user!.toJson());
    } on AuthException catch (e) {
      EasyRLoggerHelper.error('Repo otp verification failed with auth error: $e.toString()');
      // Also alternative
      // if(e.statusCode == "400") {
      //   throw const ServerException("This user already exist. Please login.");
      // }
      throw ServerException(e.message);      
    } catch(e) {
      EasyRLoggerHelper.error('Repo otp verification failed with generic error: $e.toString()');
      throw ServerException(e.toString());
    }
  }   

  @override
  Future<void> forgotPassword ({
    required String email
  }) async {
    try {
    
      await supabaseClient.auth.resetPasswordForEmail(
        email,
        redirectTo: const String.fromEnvironment(
          'PASSWORD_RESET_URL',
          defaultValue: 'https://cboye66.github.io/ezr/update-password',
        ),
      );

    } on AuthException catch (e) {
      EasyRLoggerHelper.error('Repo forgot password failed with auth error: $e.toString()');
      // Also alternative
      // if(e.statusCode == "400") {
      //   throw const ServerException("This user already exist. Please login.");
      // }
      throw ServerException(e.message);      
    } catch(e) {
      EasyRLoggerHelper.error('Repo forgot password failed with generic error: $e.toString()');
      throw ServerException(e.toString());
    }
  }   

  @override
  Future<UserModel> updatePassword ({
    required String password
  }) async {
    try {
      
   
      final response = await supabaseClient.auth.updateUser(
        UserAttributes(password: password),
      );

      if(response.user == null) {
        EasyRLoggerHelper.error('Repo password update failed with empty user');
        throw const ServerException("User is empty");
      }
      return UserModel.fromJson(response.user!.toJson());

    } on AuthException catch (e) {
      EasyRLoggerHelper.error('Repo password update failed with auth error: $e.toString()');
      // Also alternative
      // if(e.statusCode == "400") {
      //   throw const ServerException("This user already exist. Please login.");
      // }
      throw ServerException(e.message);      
    } catch(e) {
      EasyRLoggerHelper.error('Repo password failed with generic error: $e.toString()');
      throw ServerException(e.toString());
    }
  }   

  @override
  Future<void> signingOut () async {
    try {
      supabaseClient.auth.signOut();
    } catch(e) {
      EasyRLoggerHelper.error('Repo signout failed: $e.toString()');
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> deleteAccount () async {
    try {
      final response = await supabaseClient.functions.invoke(
        'delete-user-account-edge-fxn',
      );

      if (response.status != 200) {
        throw ServerException(response.data?.toString() ?? 'Delete account failed');
      }

      // Important: clear local persisted session/token on device
      await supabaseClient.auth.signOut(scope: SignOutScope.global);

    } catch(e) {
      EasyRLoggerHelper.error('Repo delete account failed: $e.toString()');
      throw ServerException(e.toString());
    }
  }
  
  @override
  Future<UserModel?> getCurrentUserData() async {
    try {
      if(currentUserSession != null) {
        final userData = await supabaseClient.from("profiles").select().eq("userId", currentUserSession!.user.id);
        return UserModel.fromJson(userData.first).copyWith(email: currentUserSession!.user.email);
      }
      return null;
    } catch (e) {
      EasyRLoggerHelper.error('Repo get current user data failed: $e.toString()');
      throw ServerException(e.toString());
    }
  }
  
}