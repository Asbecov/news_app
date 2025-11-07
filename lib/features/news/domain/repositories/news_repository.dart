import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';

import 'package:news_app/common/error/failures.dart';
import 'package:news_app/features/news/domain/models/article.dart';

abstract interface class NewsRepository {
  Future<Either<Failure, List<Article>>> getTopHeadlines({
    int page = 1,
    Category? category,
    String? query,
  });
}
