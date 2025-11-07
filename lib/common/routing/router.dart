import 'package:flutter/widgets.dart';

import 'package:go_router/go_router.dart';
import 'package:news_app/common/constants/routing_constants.dart';

final GoRouter router = GoRouter(
  initialLocation: newsPath,
  routes: <RouteBase>[
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) => Placeholder(),
      branches: <StatefulShellBranch>[
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: newsPath,
              name: newsName,
              builder: (context, state) => const Placeholder(),
              routes: <RouteBase>[
                GoRoute(
                  path: detailsPath,
                  name: detailsName,
                  builder: (context, state) => const Placeholder(),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: favouritesPath,
              name: favouritesName,
              builder: (context, state) => const Placeholder(),
            ),
          ],
        ),
      ],
    ),
  ],
);
