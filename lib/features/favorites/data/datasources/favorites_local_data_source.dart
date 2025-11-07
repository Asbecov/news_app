import 'package:news_app/features/news/domain/models/article.dart';

abstract interface class FavoritesLocalDataSource {
  Future<List<Article>> getFavorites();
  Future<void> addToFavorites(Article article);
  Future<void> removeFromFavorites(Article article);
  Future<bool> isFavorite(Article article);
}
