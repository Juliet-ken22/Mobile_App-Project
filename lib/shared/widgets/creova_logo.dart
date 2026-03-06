import 'package:flutter/material.dart';

class CreovaLogo extends StatelessWidget {
  final double size;

  const CreovaLogo({super.key, this.size = 36});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 0.18),
      decoration: BoxDecoration(
        color: Colors.white, // White background
        borderRadius: BorderRadius.circular(size * 0.25),
      ),
      child: Image.asset(
        'assets/images/creova_logo.png',
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => const Icon(
          Icons.hub_rounded,
          color: Colors.black,
        ),
      ),
    );
  }
}