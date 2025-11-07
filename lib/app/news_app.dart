import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/common/routing/router.dart';
import 'package:news_app/common/theme/app_theme.dart';
import 'package:news_app/common/di/injection_container.dart' as di;
import 'package:news_app/features/favorites/presentation/bloc/favorites_bloc.dart';
import 'package:news_app/features/news/presentation/bloc/news_bloc.dart';

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider<NewsBloc>(create: (context) => di.sl<NewsBloc>()),
      BlocProvider<FavoritesBloc>(create: (context) => di.sl<FavoritesBloc>()),
    ],
    child: MaterialApp.router(
      title: 'News App',
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
    ),
  );
}
