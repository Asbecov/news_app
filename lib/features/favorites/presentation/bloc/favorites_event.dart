import 'package:equatable/equatable.dart';
import 'package:news_app/features/news/domain/models/article.dart';

abstract class FavoritesEvent extends Equatable {
  const FavoritesEvent();

  @override
  List<Object?> get props => [];
}

class LoadFavorites extends FavoritesEvent {
  const LoadFavorites();
}

class AddFavoriteEvent extends FavoritesEvent {
  final Article article;

  const AddFavoriteEvent(this.article);

  @override
  List<Object?> get props => [article];
}

class RemoveFavoriteEvent extends FavoritesEvent {
  final String articleUrl;

  const RemoveFavoriteEvent(this.articleUrl);

  @override
  List<Object?> get props => [articleUrl];
}

class ToggleFavoriteEvent extends FavoritesEvent {
  final Article article;

  const ToggleFavoriteEvent(this.article);

  @override
  List<Object?> get props => [article];
}
