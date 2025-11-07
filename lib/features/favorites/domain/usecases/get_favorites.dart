import 'package:dartz/dartz.dart';

import 'package:news_app/common/error/failures.dart';
import 'package:news_app/common/usecases/usecase.dart';
import 'package:news_app/features/favorites/domain/repositories/favorites_repository.dart';
import 'package:news_app/features/news/domain/models/article.dart';

class GetFavorites implements UseCase<List<Article>, NoParams> {
  final FavoritesRepository repository;

  GetFavorites(this.repository);

  @override
  Future<Either<Failure, List<Article>>> call(NoParams params) async {
    return await repository.getFavorites();
  }
}
