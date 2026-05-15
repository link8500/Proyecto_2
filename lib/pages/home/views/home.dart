import 'package:flutter/material.dart';

import '../widgets/cafe_home_widgets.dart';

class CafeHomePage extends StatefulWidget {
  const CafeHomePage({super.key});

  @override
  State<CafeHomePage> createState() => _CafeHomePageState();
}

class _CafeHomePageState extends State<CafeHomePage> {
  int selectedPoint = 0;
  bool showRoutes = true;
  bool showLabs = true;
  bool showImpact = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: HomeLandingContent(
        selectedPoint: selectedPoint,
        onPointSelected: (index) => setState(() => selectedPoint = index),
        showRoutes: showRoutes,
        showLabs: showLabs,
        showImpact: showImpact,
        onRoutesChanged: (value) => setState(() => showRoutes = value),
        onLabsChanged: (value) => setState(() => showLabs = value),
        onImpactChanged: (value) => setState(() => showImpact = value),
      ),
    );
  }
}
