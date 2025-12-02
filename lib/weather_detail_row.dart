import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WeatherDetailRow extends StatelessWidget {
  final String title;
  final String value;
  final Color? textColor;

  const WeatherDetailRow({
    super.key,
    required this.title,
    required this.value,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    // Theme-aware color
    final defaultColor = textColor ?? Theme.of(context).textTheme.bodyMedium!.color;

    return Column(
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 16,
            color: defaultColor?.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 5),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: defaultColor,
          ),
        ),
      ],
    );
  }
}