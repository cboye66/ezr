import 'package:fpdart/fpdart.dart';
import 'package:easyriz/common/core/entities/user_entity.dart';
import 'package:easyriz/common/core/use_case/use_case.dart';
import 'package:easyriz/features/auth/domain/repositories/auth_repo.dart';
import 'package:easyriz/utils/exceptions/failure.dart';

class UserSignIn  implements UseCase<UserEntity, UserSignInParams>  {
  final AuthRepo authRepo;
  const UserSignIn(this.authRepo);
  
  @override
  Future<Either<Failure, UserEntity>> call(UserSignInParams params) async {
    return await authRepo.signingIn(email: params.email, password: params.password);
  }

}

class UserSignInParams {
  final String email;
  final String password;
  UserSignInParams({required this.email, required this.password}); 
}