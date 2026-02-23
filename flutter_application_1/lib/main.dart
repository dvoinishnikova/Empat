import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/cart_model.dart';
import 'app.dart';
import 'providers/theme_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider( create: (context) => CartModel()),
        ChangeNotifierProvider(create: (_) {
          final themeProvider = ThemeProvider();
          themeProvider.getDarkTheme();
          return themeProvider;
        }),
      ],
    child: const MyApp(),
    ),
    
  );
}
