import 'package:instrumentum/router/router_utils.dart';
import 'package:go_router/go_router.dart';
import 'package:instrumentum/pages/home_page.dart';
import 'package:instrumentum/pages/license_page.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: AppRoute.home.path,
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: AppRoute.license.path,
      builder: (context, state) => const LicensePage(),
    ),
  /*
    GoRoute(
      path: '/license',
      builder: (context, state) => const LicensePage(),
    ),
    GoRoute(
      path: '/clefs',
      builder: (context, state) => const ClefsPage(),
    ), 
*/
  ],
);