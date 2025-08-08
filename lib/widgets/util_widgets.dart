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

class BorderContainer extends StatelessWidget {
  final Widget child;

  const BorderContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width * 0.8,
        maxHeight: MediaQuery.of(context).size.height * 0.8
      ),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(8.0),
      ),
      padding: const EdgeInsets.all(16.0),
      child: IntrinsicHeight(
        child: IntrinsicHeight(
          child: child
        ),
      ),
    );
  } 
}