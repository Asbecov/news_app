import 'package:dartz/dartz.dart';
import 'package:news_app/common/constants/api_constants.dart';
import 'package:news_app/common/error/failures.dart';
import 'package:news_app/common/usecases/usecase.dart';
import 'package:news_app/features/news/domain/models/article.dart';
import 'package:news_app/features/news/domain/repositories/news_repository.dart';

class GetTopHeadlines implements UseCase<List<Article>, TopHeadlinesParams> {
  final NewsRepository repository;

  GetTopHeadlines(this.repository);

  @override
  Future<Either<Failure, List<Article>>> call(TopHeadlinesParams params) =>
      repository.getTopHeadlines(
        page: params.page,
        category: params.category,
        query: params.query,
      );
}

class TopHeadlinesParams {
  final int page;
  final Category category;
  final String? query;

  TopHeadlinesParams({this.page = 1, required this.category, this.query});
}
