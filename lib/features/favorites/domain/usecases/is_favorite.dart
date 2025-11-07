import 'package:dartz/dartz.dart';

import 'package:news_app/common/error/failures.dart';
import 'package:news_app/common/usecases/usecase.dart';
import 'package:news_app/features/favorites/domain/repositories/favorites_repository.dart';

class IsFavorite implements UseCase<bool, String> {
  final FavoritesRepository repository;

  IsFavorite(this.repository);

  @override
  Future<Either<Failure, bool>> call(String articleUrl) async {
    return await repository.isFavorite(articleUrl);
  }
}
