import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ForecastHourlyItem extends StatelessWidget {
  final String title;
  final String value;
  final Color textColor;

  const ForecastHourlyItem({
    super.key,
    required this.title,
    required this.value,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
            title,
            style: GoogleFonts.poppins(
                color: textColor.withOpacity(0.7),
                fontSize: 18
            )
        ),

        const SizedBox(height: 8),

        Text(
            value,
            style: GoogleFonts.poppins(
                color: textColor,
                fontSize: 20,
                fontWeight: FontWeight.w600
            )
        ),
      ],
    );
  }
}