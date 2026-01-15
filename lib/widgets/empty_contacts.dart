import "package:flutter/material.dart";
import "package:lottie/lottie.dart";

class EmptyContactsWidget extends StatelessWidget {
  const EmptyContactsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Logo top-left (if it's an image)
        Align(
          alignment: Alignment.topLeft,
          child: Image.asset(
            "assets/images/route_logo.png",
            width: 90,
            fit: BoxFit.contain,
          ),
        ),

        const Spacer(),

        // Lottie animation
        Lottie.asset(
          "assets/lottie/empty.json",
          width: 180,
        ),

        const SizedBox(height: 14),

        const Text(
          "There is No Contacts Added Here",
          style: TextStyle(fontSize: 14, color: Colors.white70),
        ),

        const Spacer(),
      ],
    );
  }
}
