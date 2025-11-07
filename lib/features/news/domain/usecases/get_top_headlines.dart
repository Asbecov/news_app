import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/article.dart';
import '../repositories/news_repository.dart';

class GetTopHeadlines implements UseCase<List<Article>, TopHeadlinesParams> {
  final NewsRepository repository;

  GetTopHeadlines(this.repository);

  @override
  Future<Either<Failure, List<Article>>> call(TopHeadlinesParams params) async {
    return await repository.getTopHeadlines(
      country: params.country,
      category: params.category,
      query: params.query,
    );
  }
}

class TopHeadlinesParams {
  final String? country;
  final String? category;
  final String? query;

  TopHeadlinesParams({this.country = 'us', this.category, this.query});
}
