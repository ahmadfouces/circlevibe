import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class CirculVibeLogo extends StatelessWidget {
  final double fontSize;
  final Color color;
  final Color dotColor;

  const CirculVibeLogo({
    super.key,
    this.fontSize = 16,
    this.color = AppColors.textPrimary,
    this.dotColor = AppColors.green,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: GoogleFonts.manrope(
          fontSize: fontSize,
          fontWeight: FontWeight.w800,
          color: color,
          letterSpacing: 2,
        ),
        children: [
          const TextSpan(text: 'CIRCUL '),
          const TextSpan(text: 'VIBE'),
          TextSpan(
            text: '.',
            style: TextStyle(
              color: dotColor,
              fontSize: fontSize * 1.2,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}
