import 'package:news_app/common/error/failures.dart';
import 'package:news_app/features/news/domain/models/article.dart';
// ignore: depend_on_referenced_packages
import 'package:freezed_annotation/freezed_annotation.dart';

part 'favorites_state.freezed.dart';

@freezed
abstract class FavoritesState with _$FavoritesState {
  const factory FavoritesState({
    required FavoritesStatus status,
    required List<Article> favorites,
    Failure? failure,
  }) = _FavoritesState;
}

enum FavoritesStatus { initial, loading, loaded, error }
