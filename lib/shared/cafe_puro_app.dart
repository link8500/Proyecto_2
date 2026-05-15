import 'package:flutter/material.dart';

import '../pages/home/view/cafe_home_page.dart';

class CafePuroApp extends StatelessWidget {
  const CafePuroApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xff2f6f4e);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sistema Biocentrico Cafetalero',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.light,
          surface: const Color(0xfff7f4ed),
        ),
        scaffoldBackgroundColor: const Color(0xfff7f4ed),
        textTheme: Theme.of(context).textTheme.apply(
          fontFamily: 'Roboto',
          bodyColor: const Color(0xff1e2b23),
          displayColor: const Color(0xff1e2b23),
        ),
        useMaterial3: true,
      ),
      home: const CafeHomePage(),
    );
  }
}
