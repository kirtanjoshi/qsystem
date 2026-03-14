import 'package:auto_route/auto_route.dart';

import 'app_router.gr.dart';

@RoutePage(name: 'EmptyRouter')
class EmptyRouterPage extends AutoRouter {
  const EmptyRouterPage({super.key});
}

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: SplashRoute.page, initial: true),
        AutoRoute(
          page: MainRoute.page,
          children: [
            AutoRoute(
              page: HomeTab.page,
              path: 'home',
              children: [
                AutoRoute(page: HomeRoute.page, path: ''),
              ],
            ),
            AutoRoute(
              page: ProjectsTab.page,
              path: 'projects',
              children: [
                AutoRoute(page: ProjectRoute.page, path: ''),
              ],
            ),
            AutoRoute(
              page: NotificationTab.page,
              path: 'notifications',
              children: [
                AutoRoute(page: NotificationRoute.page, path: ''),
              ],
            ),
            AutoRoute(
              page: UserTab.page,
              path: 'user',
              children: [
                AutoRoute(page: ProfileRoute.page, path: ''),
              ],
            ),
          ],
        ),
      ];
}


@RoutePage(name: 'HomeTab')
class HomeTabPage extends AutoRouter {
  const HomeTabPage({super.key});
}

@RoutePage(name: 'ProjectsTab')
class ProjectsTabPage extends AutoRouter {
  const ProjectsTabPage({super.key});
}

@RoutePage(name: 'NotificationTab')
class NotificationTabPage extends AutoRouter {
  const NotificationTabPage({super.key});
}

@RoutePage(name: 'UserTab')
class UserTabPage extends AutoRouter {
  const UserTabPage({super.key});
}
