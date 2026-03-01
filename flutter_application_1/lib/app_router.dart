import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'pages/home_page.dart';
import 'pages/home_tab.dart';
import 'pages/profile_page.dart';
import 'pages/settings_page.dart';
import 'app_routes.dart';
import 'pages/product_page.dart';

final GoRouter router = GoRouter(
  initialLocation: AppRoute.home.path,
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return MyHomePage(child: child);
      },
      routes: [
        GoRoute(
          path: AppRoute.home.path,
          builder: (context, state) => const HomeTab(),
        ),
        GoRoute(
          path: AppRoute.profile.path,
          builder: (context, state) => const ProfilePage(),
        ),
        GoRoute(
          path: AppRoute.settings.path,
          builder: (context, state) => const SettingsPage(),
        ),
        GoRoute(
          path: AppRoute.product.path,
          builder: (context, state) {
            
            final params = state.extra as Map<String, String>?;
            if (params == null) {
              return Scaffold(
                body: Center(child: Text("Помилка: немає параметрів продукту")),
              );
            }

            return ProductPage(
              title: params['title']!,
              price: params['price']!,
              image: params['image']!,
            );
          },
        ),
      ],
    ),
  ],
);