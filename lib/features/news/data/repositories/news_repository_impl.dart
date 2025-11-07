import 'package:dartz/dartz.dart';

import 'package:news_app/common/constants/api_constants.dart';
import 'package:news_app/common/error/exceptions.dart';
import 'package:news_app/common/error/failures.dart';
import 'package:news_app/common/network/network_info.dart';
import 'package:news_app/features/news/data/datasources/news_remote_data_source.dart';
import 'package:news_app/features/news/domain/models/article.dart';
import 'package:news_app/features/news/domain/repositories/news_repository.dart';

class NewsRepositoryImpl implements NewsRepository {
  final NewsRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  NewsRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<Article>>> getTopHeadlines({
    int page = 1,
    required Category category,
    String? query,
  }) async {
    if (!await networkInfo.isConnected) {
      return const Left(
        NetworkFailure('No internet connection. Please check your network.'),
      );
    }
    try {
      final response = await remoteDataSource.getTopHeadlines(
        page: page,
        category: category,
        query: query,
      );

      return Right(response.articles);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }
}
