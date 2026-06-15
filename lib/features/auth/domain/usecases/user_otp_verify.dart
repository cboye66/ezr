import 'package:fpdart/fpdart.dart';
import 'package:easyriz/common/core/entities/user_entity.dart';
import 'package:easyriz/common/core/use_case/use_case.dart';
import 'package:easyriz/features/auth/domain/repositories/auth_repo.dart';
import 'package:easyriz/utils/exceptions/failure.dart';

class UserOTPVerifySignup  implements UseCase<UserEntity, UserOTPVerifyParams>  {
  final AuthRepo authRepo;
  const UserOTPVerifySignup(this.authRepo);
  
  @override
  Future<Either<Failure, UserEntity>> call(UserOTPVerifyParams params) async {
    return await authRepo.otpVerifySignup(email: params.email, otpCode: params.otpCode);
  }

}

class UserOTPVerifyForgotPassword  implements UseCase<UserEntity, UserOTPVerifyParams>  {
  final AuthRepo authRepo;
  const UserOTPVerifyForgotPassword(this.authRepo);
  
  @override
  Future<Either<Failure, UserEntity>> call(UserOTPVerifyParams params) async {
    return await authRepo.otpVerifyForgotPassword(email: params.email, otpCode: params.otpCode);
  }

}

class UserOTPVerifyParams {
  final String email;
  final String otpCode;
  UserOTPVerifyParams({required this.email, required this.otpCode}); 
}

class UserForgotPassword  implements UseCase<void, UserForgotPasswordParams>  {
  final AuthRepo authRepo;
  const UserForgotPassword(this.authRepo);
  
  @override
  Future<Either<Failure, void>> call(UserForgotPasswordParams params) async {
    return await authRepo.forgotPassword(email: params.email);
  }

}
class UserForgotPasswordParams {
  final String email;
  UserForgotPasswordParams({required this.email}); 
}

class UserUpdatePassword  implements UseCase<UserEntity, UserUpdatePasswordParams>  {
  final AuthRepo authRepo;
  const UserUpdatePassword(this.authRepo);
  
  @override
  Future<Either<Failure, UserEntity>> call(UserUpdatePasswordParams params) async {
    return await authRepo.updatePassword(password: params.password);
  }

}
class UserUpdatePasswordParams {
  final String password;
  UserUpdatePasswordParams({required this.password}); 
}