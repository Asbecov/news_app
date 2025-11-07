import 'package:news_app/common/constants/api_constants.dart';
import 'package:news_app/features/news/domain/models/article.dart';

abstract interface class NewsRemoteDataSource {
  Future<List<Article>> getTopHeadlines({
    int page = 1,
    Category? category,
    String? query,
  });
}
