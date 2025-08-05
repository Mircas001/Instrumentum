import 'package:flutter/material.dart';
import 'package:instrumentum/widgets/responsive_navbar.dart';

class MainScaffold extends StatelessWidget {
  final Widget child;
  final String currentRoute;

  const MainScaffold({
    super.key,
    required this.child,
    required this.currentRoute,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 768;

    return Scaffold(
      appBar: AppBar(title: const Text('Meu App')),
      body: isDesktop
          ? Row(
              children: [
                ResponsiveNavBar(currentRoute: currentRoute),
                Expanded(child: child),
              ],
            )
          : Column(
              children: [
                Expanded(child: child),
                ResponsiveNavBar(currentRoute: currentRoute),
              ],
            ),
    );
  }
}