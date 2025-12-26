import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/planet.dart';
import '../widgets/circle_nav_button.dart';

class PlanetDetailsScreen extends StatelessWidget {
  const PlanetDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;

    if (args is! Planet) {
      return const Scaffold(
        backgroundColor: Color(0xFF0E0E0E),
        body: SafeArea(
          child: Center(
            child: Text(
              'No planet data was passed to this screen.',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      );
    }

    final planet = args;

    // Figma-like typography
    final title24 = GoogleFonts.spaceGrotesk(
      fontSize: 24,
      fontWeight: FontWeight.w700,
      height: 36 / 24,
      letterSpacing: -0.72,
      color: Colors.white,
    );

    final stat16 = GoogleFonts.spaceGrotesk(
      fontSize: 16,
      fontWeight: FontWeight.w700,
      height: 36 / 16,
      letterSpacing: -0.48,
      color: Colors.white,
    );

    final about16 = GoogleFonts.spaceGrotesk(
      fontSize: 16,
      fontWeight: FontWeight.w300,
      height: 22 / 16,
      letterSpacing: 0,
      color: Colors.white.withOpacity(0.75),
    );

    return Scaffold(
      backgroundColor: const Color(0xFF0E0E0E),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 144,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Image.asset(
                        planet.headerImagePath,
                        fit: BoxFit.cover,
                      ),
                    ),

                    Positioned.fill(
                      child: Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0xCC0E0E0E),
                              Color(0xFF0E0E0E),
                            ],
                          ),
                        ),
                      ),
                    ),

                    Positioned(
                      left: 18,
                      top: 18,
                      child: SizedBox(
                        width: 43,
                        height: 43,
                        child: CircleNavButton(
                          icon: Icons.arrow_back,
                          onTap: () => Navigator.pop(context),
                        ),
                      ),
                    ),

                    // Center title
                    Positioned.fill(
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: Padding(
                          padding: EdgeInsets.only(top: 20),
                          child: Text(
                            planet.name,
                            style: title24,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              if (planet.subtitle.isNotEmpty)
                Padding(
                  padding: EdgeInsets.only(left: 18, right: 18, top: 12),
                  child: Text(
                    planet.subtitle,
                    style: title24,
                  ),
                ),

              // ===== Planet image (343x343) =====
              Padding(
                padding:EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Center(
                  child: ConstrainedBox(
                    constraints:BoxConstraints(maxWidth: 343),
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: Image.asset(
                        planet.imagePath,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 18),
                child: Text('About', style: title24),
              ),
              SizedBox(height: 8),
              if (planet.about.isNotEmpty)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 18),
                  child: Text(planet.about, style: about16),
                ),

               SizedBox(height: 16),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: planet.stats.entries.map((e) {
                    return Text('${e.key} ${e.value}', style: stat16);
                  }).toList(),
                ),
              ),

             SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
