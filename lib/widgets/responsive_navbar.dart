import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:instrumentum/router/router_utils.dart';

class ResponsiveNavBar extends StatelessWidget {
  final String currentRoute;

  const ResponsiveNavBar({super.key, required this.currentRoute});

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 768;

    return isDesktop 
        ? _buildDesktopNav(context)
        : _buildMobileNav(context);
  }

  Widget _buildDesktopNav(BuildContext context) {
    return NavigationRail(
      selectedIndex: AppRoute.values.indexWhere((r) => r.path == currentRoute),
      onDestinationSelected: (index) => _onItemTapped(index, context),
      labelType: NavigationRailLabelType.all,
      destinations: AppRoute.values.map((route) {
        return NavigationRailDestination(
          icon: _getIconForRoute(route, false),
          selectedIcon: _getIconForRoute(route, true),
          label: Text(_getLabelForRoute(route)),
        );
      }).toList(),
    );
  }

  Widget _buildMobileNav(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: AppRoute.values.indexWhere((r) => r.path == currentRoute),
      onTap: (index) => _onItemTapped(index, context),
      items: AppRoute.values.map((route) {
        return BottomNavigationBarItem(
          icon: _getIconForRoute(route, false),
          activeIcon: _getIconForRoute(route, true),
          label: _getLabelForRoute(route),
        );
      }).toList(),
    );
  }

  void _onItemTapped(int index, BuildContext context) {
    final route = AppRoute.values[index];
    context.go(route.path);
  }

  Icon _getIconForRoute(AppRoute route, bool selected) {
    switch (route) {
      case AppRoute.home:
        return Icon(selected ? Icons.home : Icons.home_outlined);
      case AppRoute.clefs:
        return Icon(selected ? Icons.music_note : Icons.music_note_outlined);
      case AppRoute.license:  
        return Icon(selected ? Icons.balance : Icons.balance_outlined);
    }
  }

  String _getLabelForRoute(AppRoute route) {
    switch (route) {
      case AppRoute.home: return 'Home';
      case AppRoute.clefs: return 'Clefs';
      case AppRoute.license: return 'License';
    }
  }
}