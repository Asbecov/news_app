import 'package:go_router/go_router.dart';

import 'package:news_app/common/constants/routing_constants.dart';
import 'package:news_app/common/routing/scaffold_with_nav_bar.dart';
import 'package:news_app/features/favorites/presentation/screens/favorites_screen.dart';
import 'package:news_app/features/news/domain/models/article.dart';
import 'package:news_app/features/news/presentation/screens/news_screen.dart';
import 'package:news_app/features/news_details/presentation/screens/news_details_screen.dart';

final GoRouter router = GoRouter(
  initialLocation: newsPath,
  routes: <RouteBase>[
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          ScaffoldWithNavBar(navigationShell: navigationShell),
      branches: <StatefulShellBranch>[
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: newsPath,
              name: newsName,
              builder: (context, state) => const NewsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: favouritesPath,
              name: favouritesName,
              builder: (context, state) => const FavoritesScreen(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/details',
      name: detailsName,
      builder: (context, state) {
        final article = state.extra as Article;
        return NewsDetailsScreen(article: article);
      },
    ),
  ],
);
