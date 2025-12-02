import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/weather_detail_row.dart';
import 'package:weather_app/weather_provider.dart';
import 'package:animate_do/animate_do.dart';
import 'forecast_screen.dart';
import 'hourly_item.dart';
import 'theme_provider.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final weatherProvider = Provider.of<WeatherProvider>(context);
    final weather = weatherProvider.weather;
    final themeProvider = Provider.of<ThemeProvider>(context);
    final textColor = Theme.of(context).textTheme.bodyMedium!.color!;
    final secondaryColor = Theme.of(context).colorScheme.secondary;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              //  Top Bar
              FadeInDown(
                duration: const Duration(milliseconds: 800),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Grid Icon
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Theme.of(context).brightness == Brightness.light
                            ? Colors.orange.withOpacity(0.2) // Light mode
                            : Colors.blue.withOpacity(0.3),  // Dark mode
                      ),
                      child: Icon(
                        Icons.grid_view_rounded,
                        color: Theme.of(context).brightness == Brightness.light
                            ? Colors.orange.shade700
                            : Colors.white,
                        size: 25,
                      ),
                    ),

                    // Theme Toggle Buttons
                    Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).brightness == Brightness.light
                            ? Colors.grey.withOpacity(0.1)
                            : Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.all(4),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // ️ Light Button
                          GestureDetector(
                            onTap: () => themeProvider.toggleTheme(false),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: !themeProvider.isDarkMode
                                    ? Colors.orange.withOpacity(0.3)
                                    : Colors.transparent,
                              ),
                              child: Icon(
                                Icons.wb_sunny_rounded,
                                color: !themeProvider.isDarkMode
                                    ? Colors.orange.shade700
                                    : textColor,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          // Dark Button
                          GestureDetector(
                            onTap: () => themeProvider.toggleTheme(true),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: themeProvider.isDarkMode
                                    ? Colors.blue.withOpacity(0.3)
                                    : Colors.transparent,
                              ),
                              child: Icon(
                                Icons.nightlight_round,
                                color: themeProvider.isDarkMode
                                    ? Colors.white
                                    : textColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Location Text
              FadeInDown(
                duration: const Duration(milliseconds: 900),
                child: Column(
                  children: [
                    Text(
                      weatherProvider.currentLocation,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        color: textColor,
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      weather.date,
                      style: GoogleFonts.poppins(
                        color: textColor.withOpacity(0.6),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              //  Weather Image
              FadeIn(
                duration: const Duration(milliseconds: 1000),
                child: Image.asset(
                  "assets/image/w1.PNG",
                  height: 210,
                ),
              ),

              const SizedBox(height: 25),

              //  Temperature & Condition
              FadeInUp(
                duration: const Duration(milliseconds: 900),
                child: Column(
                  children: [
                    Text(
                      "${weather.temperature}°",
                      style: GoogleFonts.poppins(
                        color: textColor,
                        fontSize: 65,
                        fontWeight: FontWeight.bold,
                        height: 1,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      weather.condition,
                      style: GoogleFonts.poppins(
                        color: textColor,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 5),

              // Weather Details
              FadeInUp(
                duration: const Duration(milliseconds: 1000),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      WeatherDetailRow(title: "Temp", value: "${weather.temp}°", textColor: textColor),
                      WeatherDetailRow(title: "Wind", value: weather.wind, textColor: textColor),
                      WeatherDetailRow(title: "Humidity", value: weather.humidity, textColor: textColor),
                    ],
                  ),
                ),
              ),

              const SizedBox(height:20),

              //  Today + View Report..................

              FadeInLeft(
                duration: const Duration(milliseconds: 1000),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Today",
                      style: GoogleFonts.poppins(
                        color: textColor,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const ForecastScreen()),
                        );
                      },
                      child: Text(
                        "View Full Report",
                        style: GoogleFonts.poppins(
                          color: secondaryColor,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height:30),

              // Hourly Forecast
              FadeInUp(
                duration: const Duration(milliseconds: 1200),
                child: SizedBox(
                  height: 120,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: weatherProvider.hourlyForecast.length,
                    itemBuilder: (context, index) {
                      final hour = weatherProvider.hourlyForecast[index];
                      return HourlyItem(
                        time: hour["time"],
                        temp: hour["temp"],
                        icon: hour["icon"], // Path to asset image
                      );
                    },
                  ),
                ),

              ),
            ],
          ),
        ),
      ),
    );
  }
}
