import 'package:dartz/dartz.dart';

import 'package:news_app/common/error/failures.dart';

abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

class NoParams {}
