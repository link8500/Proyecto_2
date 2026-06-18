import 'package:flutter/material.dart';

import 'app_colors.dart';
import '../pages/admin/views/admin.dart';
import '../pages/auth/views/login.dart';
import '../pages/cliente/views/cliente.dart';
import '../pages/home/views/home.dart';
import '../pages/marketplace/views/marketplace.dart';
import '../pages/publish/views/publish.dart';

class CafePuroApp extends StatelessWidget {
  const CafePuroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sistema Biocentrico Cafetalero',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.forest,
          brightness: Brightness.light,
          surface: AppColors.linen,
        ),
        scaffoldBackgroundColor: AppColors.linen,
        textTheme: Theme.of(context).textTheme.apply(
          fontFamily: 'Roboto',
          bodyColor: AppColors.ink,
          displayColor: AppColors.ink,
        ),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const CafeHomePage(),
        '/admin': (_) => const AdminPage(),
        '/cliente': (_) => const ClientePage(),
        '/login': (_) => const LoginPage(),
        '/marketplace': (_) => const MarketplacePage(),
        '/publicar': (_) => const PublishPage(),
      },
    );
  }
}
