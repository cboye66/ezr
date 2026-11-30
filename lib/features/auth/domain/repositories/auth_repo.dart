
import 'package:fpdart/fpdart.dart';
import 'package:easyriz/common/core/entities/user_entity.dart';
import 'package:easyriz/utils/exceptions/failure.dart';

abstract interface class AuthRepo {
  Future<Either<Failure, UserEntity>> signingUp ({
    required String email, 
    required String username,
    required String password,
  });

  Future<Either<Failure, UserEntity>> signingIn ({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserEntity>> signingInWithGoogle();

  Future<Either<Failure, UserEntity>> otpVerifySignup ({
    required String email, 
    required String otpCode,
  });

  Future<Either<Failure, UserEntity>> otpVerifyForgotPassword ({
    required String email, 
    required String otpCode,
  });

  Future<Either<Failure, void>> forgotPassword ({
    required String email
  });

  Future<Either<Failure, UserEntity>> updatePassword ({
    required String password
  });

  Future<Either<Failure, void>> signingOut();
  
  Future<Either<Failure, void>> deleteAccount();

  Future<Either<Failure, UserEntity>> currentUser();
}