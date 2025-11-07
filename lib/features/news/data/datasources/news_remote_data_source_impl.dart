import 'package:news_app/common/constants/api_constants.dart';
import 'package:news_app/features/news/data/datasources/news_remote_data_source.dart';
import 'package:news_app/features/news/domain/models/article.dart';

class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  @override
  Future<List<Article>> getTopHeadlines({
    int page = 1,
    Category? category,
    String? query,
  }) async {
    // TODO: implement getTopHeadlines
    throw UnimplementedError();
  }
}
