import 'package:equatable/equatable.dart';
import 'package:news_app/common/constants/api_constants.dart';

abstract class NewsEvent extends Equatable {
  const NewsEvent();

  @override
  List<Object?> get props => [];
}

class LoadTopHeadlines extends NewsEvent {
  final Category? category;
  final String? query;

  const LoadTopHeadlines({this.category, this.query});

  @override
  List<Object?> get props => [category, query];
}

class LoadMoreTopHeadlines extends NewsEvent {
  const LoadMoreTopHeadlines();
}

class RefreshTopHeadlines extends NewsEvent {
  const RefreshTopHeadlines();
}
