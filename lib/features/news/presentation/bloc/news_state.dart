import 'package:news_app/common/constants/api_constants.dart';
import 'package:news_app/common/error/failures.dart';
import 'package:news_app/features/news/domain/models/article.dart';
// ignore: depend_on_referenced_packages
import 'package:freezed_annotation/freezed_annotation.dart';

part 'news_state.freezed.dart';

@freezed
abstract class NewsState with _$NewsState {
  const factory NewsState({
    required NewsStatus status,
    required List<Article> articles,
    required bool hasReachedMax,
    required int currentPage,
    required Category currentCategory,
    String? currentQuery,
    Failure? failure,
  }) = _NewsState;
}

enum NewsStatus { initial, loading, loaded, loadingMore, error }
