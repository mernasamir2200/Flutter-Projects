import 'package:flutter/material.dart';

import 'space/app_routes.dart';
import 'space/screens/screen_zero.dart';
import 'space/screens/explore_screen.dart';
import 'space/screens/planet_details_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.screenZero,
      routes: {
        AppRoutes.screenZero: (_) => const ScreenZero(),
        AppRoutes.explore: (_) => const ExploreScreen(),
        AppRoutes.details: (_) => const PlanetDetailsScreen(),

      },
    );
  }
}
