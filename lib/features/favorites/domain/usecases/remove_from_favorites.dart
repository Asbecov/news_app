import 'package:dartz/dartz.dart';

import 'package:news_app/common/error/failures.dart';
import 'package:news_app/common/usecases/usecase.dart';
import 'package:news_app/features/favorites/domain/repositories/favorites_repository.dart';

class RemoveFromFavorites implements UseCase<void, String> {
  final FavoritesRepository repository;

  RemoveFromFavorites(this.repository);

  @override
  Future<Either<Failure, void>> call(String articleUrl) async {
    return await repository.removeFromFavorites(articleUrl);
  }
}
