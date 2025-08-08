import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Enum que define todas as rotas do aplicativo
enum AppRoute {
  home('/'),
  clefs('/clefs'),
  license('/license');

  final String path;
  const AppRoute(this.path);
}

/// Extensão para facilitar o acesso às rotas
extension AppRouteExtension on AppRoute {
  /// Retorna o ícone associado à rota
  IconData get icon {
    switch (this) {
      case AppRoute.home:
        return Icons.home;
      case AppRoute.clefs:
        return Icons.music_note;
      case AppRoute.license:
        return Icons.balance;
    }
    // In Dart 3.0+, switch must be exhaustive or have default
    // throw Exception('Unknown route'); // Alternative if you want to handle errors
  }

  /// Retorna o ícone outline associado à rota
  IconData get outlineIcon {
    switch (this) {
      case AppRoute.home:
        return Icons.home_outlined;
      case AppRoute.clefs:
        return Icons.music_note_outlined;
      case AppRoute.license:
        return Icons.balance_outlined;
    }
    // throw Exception('Unknown route');
  }

  /// Retorna o label associado à rota
  String get label {
    switch (this) {
      case AppRoute.home:
        return 'Home';
      case AppRoute.clefs:
        return 'Clefs';
      case AppRoute.license:
        return 'License';
    }
    // throw Exception('Unknown route');
  }
}

/// Utilitários para navegação
class RouterUtils {
  /// Navega para uma rota específica
  static void goTo(BuildContext context, AppRoute route) {
    context.go(route.path);
  }

  /// Obtém a rota atual a partir do contexto
  static AppRoute? getCurrentRoute(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    return AppRoute.values.firstWhereOrNull((r) => r.path == location);
  }

  /// Verifica se a rota atual é a especificada
  static bool isCurrentRoute(BuildContext context, AppRoute route) {
    return getCurrentRoute(context) == route;
  }

  /// Cria um NavigationRailDestination para a rota especificada
  static NavigationRailDestination navRailDestination(
    AppRoute route, 
    bool isSelected,
  ) {
    return NavigationRailDestination(
      icon: Icon(isSelected ? route.icon : route.outlineIcon),
      label: Text(route.label),
    );
  }

  /// Cria um BottomNavigationBarItem para a rota especificada
  static BottomNavigationBarItem bottomNavItem(
    AppRoute route, 
    bool isSelected,
  ) {
    return BottomNavigationBarItem(
      icon: Icon(isSelected ? route.icon : route.outlineIcon),
      label: route.label,
    );
  }
}

/// Extensão auxiliar para List
extension FirstWhereOrNullExtension<E> on Iterable<E> {
  E? firstWhereOrNull(bool Function(E) test) {
    for (E element in this) {
      if (test(element)) return element;
    }
    return null;
  }
}