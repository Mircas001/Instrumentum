import 'package:instrumentum/router/router_utils.dart';
import 'package:go_router/go_router.dart';
import 'package:instrumentum/pages/home_page.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: AppRoute.home.path,
      builder: (context, state) => const HomePage(),
      routes: [
/*
        GoRoute(
          path: 'something',
          builder: (context, state) => const foobar(),
        ),
        */        // Outras rotas...
      ],
    ),
  ],
);