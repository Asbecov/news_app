import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:news_app/common/network/network_info.dart';
import 'package:news_app/common/network/network_info_impl.dart';

import 'package:news_app/features/news/data/datasources/news_api.dart';
import 'package:news_app/features/news/data/datasources/news_remote_data_source.dart';
import 'package:news_app/features/news/data/datasources/news_remote_data_source_impl.dart';
import 'package:news_app/features/news/data/repositories/news_repository_impl.dart';
import 'package:news_app/features/news/domain/repositories/news_repository.dart';
import 'package:news_app/features/news/domain/usecases/get_top_headlines.dart';
import 'package:news_app/features/news/presentation/bloc/news_bloc.dart';

import 'package:news_app/features/favorites/data/datasources/favorites_local_data_source.dart';
import 'package:news_app/features/favorites/data/datasources/favorites_local_data_source_impl.dart';
import 'package:news_app/features/favorites/data/repositories/favorites_repository_impl.dart';
import 'package:news_app/features/favorites/domain/repositories/favorites_repository.dart';
import 'package:news_app/features/favorites/domain/usecases/add_to_favorites.dart';
import 'package:news_app/features/favorites/domain/usecases/get_favorites.dart';
import 'package:news_app/features/favorites/domain/usecases/is_favorite.dart';
import 'package:news_app/features/favorites/domain/usecases/remove_from_favorites.dart';
import 'package:news_app/features/favorites/presentation/bloc/favorites_bloc.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);
  sl.registerLazySingleton<Dio>(() => Dio());
  sl.registerLazySingleton<InternetConnectionChecker>(
    () => InternetConnectionChecker(),
  );

  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

  sl.registerLazySingleton<NewsApi>(() => NewsApi(sl()));

  sl.registerLazySingleton<NewsRemoteDataSource>(
    () => NewsRemoteDataSourceImpl(newsApi: sl()),
  );

  sl.registerLazySingleton<NewsRepository>(
    () => NewsRepositoryImpl(networkInfo: sl(), remoteDataSource: sl()),
  );

  sl.registerLazySingleton(() => GetTopHeadlines(sl()));

  sl.registerFactory(() => NewsBloc(getTopHeadlines: sl()));

  sl.registerLazySingleton<FavoritesLocalDataSource>(
    () => FavoritesLocalDataSourceImpl(sharedPreferences: sl()),
  );

  sl.registerLazySingleton<FavoritesRepository>(
    () => FavoritesRepositoryImpl(localDataSource: sl()),
  );

  sl.registerLazySingleton(() => GetFavorites(sl()));
  sl.registerLazySingleton(() => AddToFavorites(sl()));
  sl.registerLazySingleton(() => RemoveFromFavorites(sl()));
  sl.registerLazySingleton(() => IsFavorite(sl()));

  sl.registerFactory(
    () => FavoritesBloc(
      getFavorites: sl(),
      addToFavoritesUseCase: sl(),
      removeFromFavoritesUseCase: sl(),
      isFavorite: sl(),
    ),
  );
}
