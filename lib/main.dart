import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/products_provider.dart';
import 'screens/home_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/order_success_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ProductsProvider()..fetchProducts(),
      child: const BlackStoreApp(),
    ),
  );
}

class BlackStoreApp extends StatefulWidget {
  const BlackStoreApp({super.key});

  @override
  State<BlackStoreApp> createState() => _BlackStoreAppState();
}

class _BlackStoreAppState extends State<BlackStoreApp> {
  bool isDarkMode = true;

  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isDarkMode = prefs.getBool('isDarkMode') ?? true;
    });
  }

  Future<void> _toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isDarkMode = !isDarkMode;
      prefs.setBool('isDarkMode', isDarkMode);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ONYX',
      debugShowCheckedModeBanner: false,
      theme: isDarkMode ? ThemeData.dark() : ThemeData.light(),
      home: SplashScreen(toggleTheme: _toggleTheme),
      routes: {
        '/orderSuccess': (_) => const OrderSuccessScreen(),
      },
    );
  }
}
