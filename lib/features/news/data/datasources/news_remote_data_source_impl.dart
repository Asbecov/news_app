import 'package:dio/dio.dart';
import 'package:news_app/common/constants/api_constants.dart';
import 'package:news_app/common/error/exceptions.dart';
import 'package:news_app/features/news/data/datasources/news_api.dart';
import 'package:news_app/features/news/data/datasources/news_remote_data_source.dart';
import 'package:news_app/features/news/data/entities/api_response.dart';

class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  final NewsApi newsApi;

  NewsRemoteDataSourceImpl({required this.newsApi});

  @override
  Future<ApiResponse> getTopHeadlines({
    int page = 1,
    required Category category,
    String? query,
  }) async {
    try {
      final response = await newsApi.getTopHeadlines(
        query,
        category.name,
        page,
      );
      return response;
    } on DioException catch (e) {
      if (e.response != null) {
        final statusCode = e.response!.statusCode;
        throw ServerException('Error $statusCode: Server error occurred');
      } else if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.sendTimeout) {
        throw ServerException('Request timeout. Please try again.');
      } else if (e.type == DioExceptionType.unknown) {
        throw NetworkException('Network error. Please check your connection.');
      } else {
        throw ServerException('Failed to fetch news: ${e.message}');
      }
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }
}
