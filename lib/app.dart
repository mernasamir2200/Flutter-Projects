import "package:flutter/material.dart";
import "screens/splash_screen.dart";

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Route Contacts",
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF29384D),
        fontFamily: null,
      ),
      home: const SplashScreen(),
    );
  }
}
