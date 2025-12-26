import 'package:flutter/material.dart';

class CircleNavButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const CircleNavButton({
    super.key,
    required this.icon,
    required this.onTap,
  });

  static const red = Color(0xFFEE403D);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 43,
      height: 43,
      child: Material(
        color: red,
        shape: CircleBorder(),
        child: InkWell(
          customBorder:CircleBorder(),
          onTap: onTap,
          child: Icon(icon, color: Colors.white, size: 24),
        ),
      ),
    );
  }
}
