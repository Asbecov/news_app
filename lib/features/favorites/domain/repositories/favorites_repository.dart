import 'package:dartz/dartz.dart';

import 'package:news_app/common/error/failures.dart';
import 'package:news_app/features/news/domain/models/article.dart';

abstract interface class FavoritesRepository {
  Future<Either<Failure, List<Article>>> getFavorites();
  Future<Either<Failure, void>> addToFavorites(Article article);
  Future<Either<Failure, void>> removeFromFavorites(String articleUrl);
  Future<Either<Failure, bool>> isFavorite(String articleUrl);
}
