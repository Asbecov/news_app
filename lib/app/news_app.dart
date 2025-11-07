import 'package:flutter/material.dart';
import 'package:news_app/common/routing/router.dart';
import 'package:news_app/common/theme/app_theme.dart';

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    title: 'News App',
    routerConfig: router,
    debugShowCheckedModeBanner: false,
    theme: lightTheme,
    darkTheme: darkTheme,
  );
}
