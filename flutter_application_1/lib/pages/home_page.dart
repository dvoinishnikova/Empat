import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/cart_icon.dart';
import '../app_routes.dart';

class MyHomePage extends StatelessWidget {
  final Widget child;

  const MyHomePage({super.key, required this.child});

  int _calculateIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();

    if (location.startsWith(AppRoute.profile.path)) return 1;
    if (location.startsWith(AppRoute.settings.path)) return 2;
    return 0;
  }

  void _onTap(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.go(AppRoute.home.path);
        break;
      case 1:
        context.go(AppRoute.profile.path);
        break;
      case 2:
        context.go(AppRoute.settings.path);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = _calculateIndex(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Shop App"),
        actions: const [CartIcon()],
      ),
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) => _onTap(context, index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}