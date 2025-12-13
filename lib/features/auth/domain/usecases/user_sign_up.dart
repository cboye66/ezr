import 'package:fpdart/fpdart.dart';
import 'package:easyriz/common/core/entities/user_entity.dart';
import 'package:easyriz/common/core/use_case/use_case.dart';
import 'package:easyriz/features/auth/domain/repositories/auth_repo.dart';
import 'package:easyriz/utils/exceptions/failure.dart';

class UserSignUp implements UseCase<UserEntity, UserSignUpParams> {
  final AuthRepo authRepo;
  const UserSignUp(this.authRepo);

  @override
  Future<Either<Failure, UserEntity>> call(UserSignUpParams params) async {
    return await authRepo.signingUp(email: params.email, username: params.username, password: params.password);
  }

}

class UserSignUpParams {
  final String email;
  final String username;
  final String password;
  UserSignUpParams({required this.email, required this.username, required this.password}); 
}