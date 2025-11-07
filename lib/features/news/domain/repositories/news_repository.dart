import 'package:dartz/dartz.dart';

import 'package:news_app/common/error/failures.dart';
import 'package:news_app/features/news/domain/models/article.dart';

abstract class NewsRepository {
  Future<Either<Failure, List<Article>>> getTopHeadlines({
    String? country,
    String? category,
    String? query,
  });
}
