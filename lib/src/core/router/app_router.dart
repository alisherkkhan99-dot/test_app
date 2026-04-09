import 'package:auto_route/auto_route.dart';

import 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: SplashRoute.page, initial: true),
        AutoRoute(
          page: HomeRoute.page,
          children: [
            AutoRoute(page: NewsListRoute.page),
            AutoRoute(page: FavoritesRoute.page),
          ],
        ),
        AutoRoute(page: NewsDetailRoute.page),
      ];
}
