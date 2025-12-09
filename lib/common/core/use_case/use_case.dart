import 'package:fpdart/fpdart.dart';
import 'package:easyriz/utils/exceptions/failure.dart';

abstract interface class UseCase<SuccessType, Params> { 
  Future<Either<Failure, SuccessType>> call (Params params);
}

class NoParams {}