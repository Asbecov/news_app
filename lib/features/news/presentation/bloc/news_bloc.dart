import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:news_app/common/constants/api_constants.dart';
import 'package:news_app/features/news/domain/usecases/get_top_headlines.dart';
import 'package:news_app/features/news/presentation/bloc/news_event.dart';
import 'package:news_app/features/news/presentation/bloc/news_state.dart';

class NewsBloc extends Bloc<NewsEvent, NewsState> {
  final GetTopHeadlines getTopHeadlines;

  NewsBloc({required this.getTopHeadlines})
    : super(
        NewsState(
          status: NewsStatus.initial,
          currentCategory: Category.general,
          articles: [],
          hasReachedMax: false,
          currentPage: 0,
        ),
      ) {
    on<LoadTopHeadlines>(_onLoadTopHeadlines);
    on<LoadMoreTopHeadlines>(_onLoadMoreTopHeadlines);
    on<RefreshTopHeadlines>(_onRefreshTopHeadlines);
  }

  Future<void> _onLoadTopHeadlines(
    LoadTopHeadlines event,
    Emitter<NewsState> emit,
  ) async {
    emit(
      state.copyWith(
        status: NewsStatus.loading,
        failure: null,
        currentCategory: event.category ?? state.currentCategory,
        currentQuery: event.query,
      ),
    );

    final result = await getTopHeadlines(
      TopHeadlinesParams(
        page: 1,
        category: state.currentCategory,
        query: state.currentQuery,
      ),
    );

    result.fold(
      (failure) =>
          emit(state.copyWith(status: NewsStatus.error, failure: failure)),
      (articles) {
        final bool hasReachedMax = articles.length < pageSize;

        emit(
          state.copyWith(
            status: NewsStatus.loaded,
            articles: articles,
            hasReachedMax: hasReachedMax,
            currentPage: 1,
          ),
        );
      },
    );
  }

  Future<void> _onLoadMoreTopHeadlines(
    LoadMoreTopHeadlines event,
    Emitter<NewsState> emit,
  ) async {
    final NewsStatus currentStatus = state.status;

    if (currentStatus != NewsStatus.loaded) return;

    if (state.hasReachedMax) return;

    emit(state.copyWith(status: NewsStatus.loadingMore, failure: null));

    final int nextPage = state.currentPage + 1;

    final result = await getTopHeadlines(
      TopHeadlinesParams(
        page: nextPage,
        category: state.currentCategory,
        query: state.currentQuery,
      ),
    );

    result.fold(
      (failure) {
        emit(state.copyWith(status: NewsStatus.error, failure: failure));
      },
      (newArticles) {
        final hasReachedMax = newArticles.length < pageSize;
        final allArticles = [...state.articles, ...newArticles];

        emit(
          state.copyWith(
            status: NewsStatus.loaded,
            articles: allArticles,
            hasReachedMax: hasReachedMax,
            currentPage: nextPage,
          ),
        );
      },
    );
  }

  Future<void> _onRefreshTopHeadlines(
    RefreshTopHeadlines event,
    Emitter<NewsState> emit,
  ) async {
    add(const LoadTopHeadlines());
  }
}
