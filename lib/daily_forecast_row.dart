import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:weather_icons/weather_icons.dart';

class DailyForecastRow extends StatelessWidget {
  final String day;
  final String condition;
  final String temp;
  final String wind;
  final dynamic icon;
  final Color textColor;

  const DailyForecastRow({
    super.key,
    required this.day,
    required this.condition,
    required this.temp,
    required this.wind,
    required this.icon,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 18,horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
              day,
              style: GoogleFonts.poppins(
                  color: textColor.withOpacity(0.6),
                  fontSize: 18,
                  fontWeight: FontWeight.w600
              )
          ),
          Row(
            children: [
              icon is String
                  ? Image.asset(
                  icon,
                  height: 30,
                  width: 30
              )
                  : BoxedIcon(
                  icon,
                  color: textColor,
                  size: 24
              ),

              const SizedBox(width: 8),

              Text(
                  condition,
                  style: GoogleFonts.poppins(
                    color: textColor.withOpacity(0.6),
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  )
              ),
            ],
          ),
          Text(
              temp,
              style: GoogleFonts.poppins(
                  color: textColor,
                  fontSize: 20,
                  fontWeight: FontWeight.w600
              )
          ),
          Text(
              wind,
              style: GoogleFonts.poppins(
                  color: textColor.withOpacity(0.8),
                  fontSize: 20,
                  fontWeight: FontWeight.w500
              )
          ),
        ],
      ),
    );
  }
}