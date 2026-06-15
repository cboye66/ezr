import 'package:fpdart/fpdart.dart';
import 'package:easyriz/common/core/use_case/use_case.dart';
import 'package:easyriz/features/auth/domain/repositories/auth_repo.dart';
import 'package:easyriz/utils/exceptions/failure.dart';

class UserSignOut implements UseCase<void, NoParams> {
  final AuthRepo authRepo;
  const UserSignOut(this.authRepo);

  @override
  Future<Either<Failure, void>> call(NoParams params) async {
    return await authRepo.signingOut();
  }

}

class UserDeleteAccount implements UseCase<void, NoParams> {
  final AuthRepo authRepo;
  const UserDeleteAccount(this.authRepo);

  @override
  Future<Either<Failure, void>> call(NoParams params) async {
    return await authRepo.deleteAccount();
  }

}