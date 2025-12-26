import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HeaderCard extends StatelessWidget {
  final String headerImagePath;

  const HeaderCard({super.key, required this.headerImagePath});

  static const _bg = Color(0xFF0E0E0E);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: SizedBox(
        height: 237,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(headerImagePath, fit: BoxFit.cover),

            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.65),
                    _bg.withOpacity(0.95),
                  ],
                ),
              ),
            ),

            // content
            Padding(
              padding:EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                children: [
                  SizedBox(height:40),
                  Text(
                    'Explore',
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      height: 1.5,
                      letterSpacing: -0.7,
                      color: Colors.white,
                    ),
                  ),
                  Spacer(),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Which planet\nwould you like to explore?',
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        height: 1.5,
                        letterSpacing: -0.7,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
