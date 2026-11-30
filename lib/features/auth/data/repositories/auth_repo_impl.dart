import 'package:easyriz/common/core/entities/user_entity.dart';
import 'package:easyriz/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:easyriz/utils/exceptions/failure.dart';
import 'package:easyriz/utils/exceptions/server_exception.dart';
import 'package:fpdart/fpdart.dart';
import 'package:easyriz/features/auth/domain/repositories/auth_repo.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;

class AuthRepoImpl implements AuthRepo {
  final AuthRemoteDataSource authRemoteDataSource;
  AuthRepoImpl(this.authRemoteDataSource);

  @override
  Future<Either<Failure, UserEntity>> signingUp ({
    required String email, 
    required String username,
    required String password,
  }) async {
    return _getUser(
      () async => await authRemoteDataSource.signingUp(
        email: email, 
        password: password,
        username: username
      ),
    );
    // Alternative   
    // try {
    //   final user = await authRemoteDataSource.signingUp(username: username, email: email, password: password);
    //   return right(user);
    // } on ServerException catch (e) {
    //   return left(Failure(e.message));
    // }
  }


  @override
  Future<Either<Failure, UserEntity>> otpVerifySignup ({
    required String email, 
    required String otpCode,
  }) async {
    return _getUser(
      () async => await authRemoteDataSource.otpVerifySignup(
        email: email, 
        otpCode: otpCode
      ),
    );
    // Alternative   
    // try {
    //   final user = await authRemoteDataSource.signingIn(email: email, password: password);
    //   return right(user);
    // } on ServerException catch (e) {
    //   return left(Failure(e.message));
    // }
  }

  @override
  Future<Either<Failure, UserEntity>> otpVerifyForgotPassword ({
    required String email, 
    required String otpCode,
  }) async {
    return _getUser(
      () async => await authRemoteDataSource.otpVerifyForgotPassword(
        email: email, 
        otpCode: otpCode
      ),
    );
    // Alternative   
    // try {
    //   final user = await authRemoteDataSource.signingIn(email: email, password: password);
    //   return right(user);
    // } on ServerException catch (e) {
    //   return left(Failure(e.message));
    // }
  }  

  @override
  Future<Either<Failure, void>> forgotPassword({required String email}) async {
    try {
      await authRemoteDataSource.forgotPassword(email: email);
      return right(null);
    } on sb.AuthException catch (e) {
      return left(Failure(e.message));
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }      
  }    

  @override
  Future<Either<Failure, UserEntity>> updatePassword({required String password}) async {
    return _getUser(
      () async => await authRemoteDataSource.updatePassword(
        password: password, 
      ),
    );     
  }  

  @override
  Future<Either<Failure, UserEntity>> signingInWithGoogle() async {
    return _getUser(() async => await authRemoteDataSource.signingInWithGoogle());
  }

  @override
  Future<Either<Failure, UserEntity>> signingIn ({
    required String email, 
    required String password,
  }) async {
    return _getUser(
      () async => await authRemoteDataSource.signingIn(
        email: email, 
        password: password
      ),
    );
    // Alternative   
    // try {
    //   final user = await authRemoteDataSource.signingIn(email: email, password: password);
    //   return right(user);
    // } on ServerException catch (e) {
    //   return left(Failure(e.message));
    // }
  }

 
  Future<Either<Failure, UserEntity>> _getUser(Future<UserEntity> Function() fn) async {
    try {
      //final user = await authRemoteDataSource.signingUp(username: username, email: email, password: password);
      final user = await fn();
      return right(user);
    } on sb.AuthException catch (e) {
      return left(Failure(e.message));
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }  
  }

  @override
  Future<Either<Failure, void>> signingOut() async {
    try {
      await authRemoteDataSource.signingOut();
      return right(null);
    } on sb.AuthException catch (e) {
      return left(Failure(e.message));
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }      
  }

  @override
  Future<Either<Failure, void>> deleteAccount() async {
    try {
      await authRemoteDataSource.deleteAccount();
      return right(null);
    } on sb.AuthException catch (e) {
      return left(Failure(e.message));
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }      
  }

  @override
  Future<Either<Failure, UserEntity>> currentUser() async {
    try {
      final user = await authRemoteDataSource.getCurrentUserData();
      if(user != null){
        return right(user);
      }
      return left(Failure("User not logged in"));
    } on sb.AuthException catch (e) {
      return left(Failure(e.message));
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }      
  }
}