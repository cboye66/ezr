import 'package:fpdart/fpdart.dart';
import 'package:easyriz/common/core/entities/user_entity.dart';
import 'package:easyriz/common/core/use_case/use_case.dart';
import 'package:easyriz/features/auth/domain/repositories/auth_repo.dart';
import 'package:easyriz/utils/exceptions/failure.dart';

class UserOTPVerify  implements UseCase<UserEntity, UserOTPVerifyParams>  {
  final AuthRepo authRepo;
  const UserOTPVerify(this.authRepo);
  
  @override
  Future<Either<Failure, UserEntity>> call(UserOTPVerifyParams params) async {
    return await authRepo.otpVerify(email: params.email, otpCode: params.otpCode);
  }

}

class UserOTPVerifyParams {
  final String email;
  final String otpCode;
  UserOTPVerifyParams({required this.email, required this.otpCode}); 
}