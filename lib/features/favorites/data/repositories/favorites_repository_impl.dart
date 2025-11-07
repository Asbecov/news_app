import 'package:dartz/dartz.dart';
import 'package:news_app/common/error/exceptions.dart';
import 'package:news_app/common/error/failures.dart';
import 'package:news_app/features/favorites/data/datasources/favorites_local_data_source.dart';
import 'package:news_app/features/favorites/domain/repositories/favorites_repository.dart';
import 'package:news_app/features/news/domain/models/article.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final FavoritesLocalDataSource localDataSource;

  FavoritesRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<Article>>> getFavorites() async {
    try {
      final favorites = await localDataSource.getFavorites();
      return Right(favorites);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(CacheFailure('Failed to load favorites: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> addToFavorites(Article article) async {
    try {
      await localDataSource.addToFavorites(article);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(CacheFailure('Failed to add to favorites: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> removeFromFavorites(String articleUrl) async {
    try {
      final favorites = await localDataSource.getFavorites();
      final article = favorites.firstWhere((a) => a.url == articleUrl);
      await localDataSource.removeFromFavorites(article);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(
        CacheFailure('Failed to remove from favorites: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Either<Failure, bool>> isFavorite(String articleUrl) async {
    try {
      final favorites = await localDataSource.getFavorites();
      final isFav = favorites.any((a) => a.url == articleUrl);
      return Right(isFav);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(
        CacheFailure('Failed to check favorite status: ${e.toString()}'),
      );
    }
  }
}
