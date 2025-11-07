import 'package:dio/dio.dart';
import 'package:news_app/common/constants/api_constants.dart';
import 'package:news_app/features/news/data/entities/api_response.dart';
// ignore: depend_on_referenced_packages
import 'package:retrofit/retrofit.dart';

part 'news_api.g.dart';

@RestApi(baseUrl: baseUrl)
abstract class NewsApi {
  factory NewsApi(Dio dio, {String? baseUrl}) = _NewsApi;

  @GET("top-headlines")
  Future<ApiResponse> getTopHeadlines(
    @Query("q") String? query,
    @Query("category") String category,
    @Query("page") int? page, {
    @Query("apiKey") String apiKey = apiKey,
    @Query("pageSize") int pageSize = pageSize,
  });
}
