import 'dart:convert';

import 'package:news_app/features/news/domain/models/article.dart';
import 'package:news_app/features/news/data/entities/article_entity.dart';
import 'package:news_app/features/favorites/data/datasources/favorites_local_data_source.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesLocalDataSourceImpl implements FavoritesLocalDataSource {
  static const String _favoritesKey = 'favorites';
  final SharedPreferences sharedPreferences;

  FavoritesLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<List<Article>> getFavorites() async {
    final jsonString = sharedPreferences.getString(_favoritesKey);
    if (jsonString == null) return [];

    final List<dynamic> jsonList = json.decode(jsonString);
    return jsonList.map((json) => ArticleEntity.fromJson(json)).toList();
  }

  @override
  Future<void> addToFavorites(Article article) async {
    final favorites = await getFavorites();

    if (!favorites.any((a) => a.url == article.url)) {
      favorites.add(article);
      await _saveFavorites(favorites);
    }
  }

  @override
  Future<void> removeFromFavorites(Article article) async {
    final favorites = await getFavorites();
    favorites.removeWhere((a) => a.url == article.url);
    await _saveFavorites(favorites);
  }

  @override
  Future<bool> isFavorite(Article article) async {
    final favorites = await getFavorites();
    return favorites.any((a) => a.url == article.url);
  }

  Future<void> _saveFavorites(List<Article> favorites) async {
    final jsonList = favorites
        .map((article) => (article as ArticleEntity).toJson())
        .toList();
    final jsonString = json.encode(jsonList);
    await sharedPreferences.setString(_favoritesKey, jsonString);
  }
}
