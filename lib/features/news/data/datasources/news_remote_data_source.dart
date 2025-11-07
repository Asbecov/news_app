import 'package:news_app/common/constants/api_constants.dart';
import 'package:news_app/features/news/data/entities/api_response.dart';

abstract interface class NewsRemoteDataSource {
  Future<ApiResponse> getTopHeadlines({
    int page = 1,
    required Category category,
    String? query,
  });
}
