import 'package:flutter/material.dart';
import 'package:madshop_ui_potapkin/pages/start_splash_screen.dart';
import 'package:madshop_ui_potapkin/pages/create_account_screen.dart';
import 'package:madshop_ui_potapkin/pages/login_screen.dart';
import 'package:madshop_ui_potapkin/pages/password_screen.dart';
import 'package:madshop_ui_potapkin/pages/shop_screen.dart';
import 'package:madshop_ui_potapkin/pages/favorites_screen.dart';
import 'package:madshop_ui_potapkin/pages/cart_screen.dart';
import 'package:madshop_ui_potapkin/pages/product_details_screen.dart';

class ShopApp extends StatelessWidget {
  const ShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const StartSplashScreen(),
        '/create': (context) => const CreateAccountScreen(),
        '/login': (context) => const LoginScreen(),
        '/password': (context) => const PasswordScreen(),
        '/shop': (context) => const ShopScreen(),
        '/favorites': (context) => const FavoritesScreen(),
        '/cart': (context) => const CartScreen(),
        '/product': (context) => const ProductDetailsScreen(),
      },
    );
  }
}
