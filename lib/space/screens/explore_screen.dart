import 'package:flutter/material.dart';
import '../data/planets.dart';
import '../models/planet.dart';
import '../app_routes.dart';
import '../widgets/header_card.dart';
import '../widgets/circle_nav_button.dart';
import '../widgets/primary_button.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  static const bg = Color(0xFF0E0E0E);

  final PageController _controller = PageController();
  int _index = 0;

  Planet get current => planets[_index];

  void _goTo(int newIndex) {
    if (newIndex < 0 || newIndex >= planets.length) return;
    _controller.animateToPage(
      newIndex,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      extendBodyBehindAppBar: true,
      body: Column(
        children: [
          Transform.translate(
            offset: Offset(0, -30),
            child: HeaderCard(headerImagePath: current.headerImagePath)
            ,
          ),

          SizedBox(height: 16),
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: _controller,
                    itemCount: planets.length,
                    onPageChanged: (i) => setState(() => _index = i),
                    itemBuilder: (_, i) {
                      final p = planets[i];
                      return Center(
                        child: Image.asset(
                          p.imagePath,
                          fit: BoxFit.contain,
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CircleNavButton(
                      icon: Icons.arrow_back,
                      onTap: () => _goTo(_index - 1),
                    ),
                    Text(
                      current.name,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    CircleNavButton(
                      icon: Icons.arrow_forward,
                      onTap: () => _goTo(_index + 1),
                    ),
                  ],
                ),
                SizedBox(height: 52),
                PrimaryButton(
                  text: 'Explore ${current.name}',
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.details,
                      arguments: current,
                    );
                  },
                ),
                SizedBox(height: 22),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
