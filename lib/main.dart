import 'package:flutter/material.dart';
import 'package:minimal_ecommerce_app/model/shop.dart';
import 'package:minimal_ecommerce_app/pages/cart_page.dart';
import 'package:minimal_ecommerce_app/pages/shop_page.dart';
import 'package:minimal_ecommerce_app/pages/splash_screen.dart';
import 'package:minimal_ecommerce_app/theme/theme_data.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Shop(),
      child: const MyApp(),
    )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: lightMode,
      initialRoute: '/',
      routes: {
        '/' : (context) => SplashScreen(),
        '/shop_page' : (context) => ShopPage(),
        '/cart-page' : (context) => CartPage(),
      },
    );
  }
}
