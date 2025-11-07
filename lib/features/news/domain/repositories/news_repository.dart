import 'package:dartz/dartz.dart';

import 'package:news_app/common/constants/api_constants.dart';
import 'package:news_app/common/error/failures.dart';
import 'package:news_app/features/news/domain/models/article.dart';

abstract interface class NewsRepository {
  Future<Either<Failure, List<Article>>> getTopHeadlines({
    int page = 1,
    required Category category,
    String? query,
  });
}
