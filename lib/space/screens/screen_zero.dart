import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../app_routes.dart';

class ScreenZero extends StatelessWidget {
  const ScreenZero({super.key});

  static const Color bg = Color(0xFF0E0E0E);
  static const Color red = Color(0xFFE53935);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: bg,
      body: Stack(
        children: [
          Positioned(
            top: 33,
            left: -398,
            width: 740,
            height: 746,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(50),
              ),
              child: Image.asset(
                'assets/images/cccebacc1ae7febd0f042b68b08d2054cf466c07.png',
                fit: BoxFit.cover,
                alignment: Alignment.topRight,
              ),
            ),
          ),



          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 319),
                Text(
                  'Explore\nThe\nUniverse',
                  textAlign: TextAlign.left,
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w900,
                    fontSize: 48,
                    height: 1.0,
                    letterSpacing: 0,
                    color: Colors.white,
                  ),
                ),

                SizedBox(height: 330),

                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.explore);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: red,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding:EdgeInsets.all(16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(29),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Explore',
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.w600,
                            fontSize: 20,
                            height: 1.0,
                            letterSpacing: 0,
                          ),
                        ),
                        Icon(Icons.arrow_forward, size: 22),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
