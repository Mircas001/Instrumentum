import 'package:go_router/go_router.dart';
import 'package:instrumentum/pages/home_page.dart';
//import 'package:instrumentum/pages/about_page.dart';
//import 'package:instrumentum/pages/license_page.dart';
final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomePage(),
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