import 'package:fpdart/fpdart.dart';
import 'package:easyriz/common/core/entities/user_entity.dart';
import 'package:easyriz/common/core/use_case/use_case.dart';
import 'package:easyriz/features/auth/domain/repositories/auth_repo.dart';
import 'package:easyriz/utils/exceptions/failure.dart';

class CurrentUser  implements UseCase<UserEntity, NoParams>  {
  final AuthRepo authRepo;
  const CurrentUser(this.authRepo);
  
  @override
  Future<Either<Failure, UserEntity>> call(NoParams params) async {
    return await authRepo.currentUser();
  }

}
