import 'package:easyriz/common/core/entities/user_entity.dart';
import 'package:easyriz/common/core/use_case/use_case.dart';
import 'package:easyriz/features/auth/domain/repositories/auth_repo.dart';
import 'package:easyriz/utils/exceptions/failure.dart';
import 'package:fpdart/fpdart.dart';

class UserSignInWithGoogle implements UseCase<UserEntity, NoParams> {
  final AuthRepo authRepo;
  UserSignInWithGoogle(this.authRepo);

  @override
  Future<Either<Failure, UserEntity>> call(NoParams params) =>
      authRepo.signingInWithGoogle();
}
