
import 'package:ecommerce/theme/dark_mode.dart';
import 'package:ecommerce/theme/light_mode.dart';
import 'package:ecommerce/theme/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/pages/about_page.dart';
import 'package:ecommerce/pages/cart_page.dart';
import 'package:ecommerce/pages/intro_page.dart';
import 'package:ecommerce/pages/products_page.dart';
import 'package:ecommerce/pages/settings_page.dart';
import 'package:ecommerce/pages/shop_page.dart';
import 'package:provider/provider.dart';
import 'package:ecommerce/models/shop.dart';

void main() {
  runApp(
    MultiProvider(providers: [
      ChangeNotifierProvider(create: (context) => Shop()),
      ChangeNotifierProvider(create: (context) => ThemeProvider()),
    ],
    child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: lightMode(),
      darkTheme: darkMode(),
      themeMode: Provider.of<ThemeProvider>(context).themeMode,
      home:  const IntroPage(), 
      routes: {
        '/intro': (context) => const IntroPage(),
        '/shop': (context) => const ShopPage(),
        '/products': (context) => const MyDrawerPage(),
        '/cart': (context) => const Cart(),
        '/about': (context) => const AboutPage(),
        '/settings': (context) => const SettingsPage(),
      },
    );
  }
}
