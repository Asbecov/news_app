import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/common/usecases/usecase.dart';
import 'package:news_app/features/favorites/domain/usecases/add_to_favorites.dart';
import 'package:news_app/features/favorites/domain/usecases/get_favorites.dart';
import 'package:news_app/features/favorites/domain/usecases/is_favorite.dart';
import 'package:news_app/features/favorites/domain/usecases/remove_from_favorites.dart';
import 'package:news_app/features/favorites/presentation/bloc/favorites_event.dart';
import 'package:news_app/features/favorites/presentation/bloc/favorites_state.dart';

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  final GetFavorites getFavorites;
  final AddToFavorites addToFavoritesUseCase;
  final RemoveFromFavorites removeFromFavoritesUseCase;
  final IsFavorite isFavorite;

  FavoritesBloc({
    required this.getFavorites,
    required this.addToFavoritesUseCase,
    required this.removeFromFavoritesUseCase,
    required this.isFavorite,
  }) : super(
         const FavoritesState(status: FavoritesStatus.initial, favorites: []),
       ) {
    on<LoadFavorites>(_onLoadFavorites);
    on<AddFavoriteEvent>(_onAddFavorite);
    on<RemoveFavoriteEvent>(_onRemoveFavorite);
    on<ToggleFavoriteEvent>(_onToggleFavorite);
  }

  Future<void> _onLoadFavorites(
    LoadFavorites event,
    Emitter<FavoritesState> emit,
  ) async {
    emit(state.copyWith(status: FavoritesStatus.loading));

    final result = await getFavorites(NoParams());

    result.fold(
      (failure) =>
          emit(state.copyWith(status: FavoritesStatus.error, failure: failure)),
      (favorites) => emit(
        state.copyWith(status: FavoritesStatus.loaded, favorites: favorites),
      ),
    );
  }

  Future<void> _onAddFavorite(
    AddFavoriteEvent event,
    Emitter<FavoritesState> emit,
  ) async {
    final result = await addToFavoritesUseCase(event.article);

    await result.fold(
      (failure) async =>
          emit(state.copyWith(status: FavoritesStatus.error, failure: failure)),
      (_) async {
        // Перезагружаем список избранного
        add(const LoadFavorites());
      },
    );
  }

  Future<void> _onRemoveFavorite(
    RemoveFavoriteEvent event,
    Emitter<FavoritesState> emit,
  ) async {
    final result = await removeFromFavoritesUseCase(event.articleUrl);

    await result.fold(
      (failure) async =>
          emit(state.copyWith(status: FavoritesStatus.error, failure: failure)),
      (_) async {
        // Перезагружаем список избранного
        add(const LoadFavorites());
      },
    );
  }

  Future<void> _onToggleFavorite(
    ToggleFavoriteEvent event,
    Emitter<FavoritesState> emit,
  ) async {
    final isFavResult = await isFavorite(event.article.url);

    await isFavResult.fold(
      (failure) async =>
          emit(state.copyWith(status: FavoritesStatus.error, failure: failure)),
      (isFav) async {
        if (isFav) {
          add(RemoveFavoriteEvent(event.article.url));
        } else {
          add(AddFavoriteEvent(event.article));
        }
      },
    );
  }

  // Helper method to check if article is favorite
  bool isArticleFavorite(String articleUrl) {
    return state.favorites.any((article) => article.url == articleUrl);
  }
}
