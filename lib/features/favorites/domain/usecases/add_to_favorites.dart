import 'package:dartz/dartz.dart';

import 'package:news_app/common/error/failures.dart';
import 'package:news_app/common/usecases/usecase.dart';
import 'package:news_app/features/favorites/domain/repositories/favorites_repository.dart';
import 'package:news_app/features/news/domain/models/article.dart';

class AddToFavorites implements UseCase<void, Article> {
  final FavoritesRepository repository;

  AddToFavorites(this.repository);

  @override
  Future<Either<Failure, void>> call(Article article) async {
    return await repository.addToFavorites(article);
  }
}
