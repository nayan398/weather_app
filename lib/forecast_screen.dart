import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';
import 'daily_forecast_row.dart';
import 'forecast_provider.dart';
import 'forecast_hourly_item.dart';
import 'theme_provider.dart';

class ForecastScreen extends StatelessWidget {
  const ForecastScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final forecastProvider = Provider.of<ForecastProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;
    final textColor = isDark ? Colors.white.withOpacity(0.9) : Colors.black.withOpacity(0.9);
    final scaffoldColor = isDark ? const Color(0xFF0B1724) : Colors.white;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              //  Back & Settings..................................
              FadeInDown(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color:
                          isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                            Icons.arrow_back_ios_new,
                            color: textColor,
                            size: 20
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {},
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                            Icons.settings,
                            color: textColor,
                            size: 20
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // Tomorrow ..................
              FadeInDown(
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // image...............................
                      Image.asset(
                        "assets/image/w2.PNG",
                        height: 190,
                        width: 180,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(width: 30),

                      // Text...................
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Tomorrow",
                            style: GoogleFonts.poppins(
                              color: textColor,
                              fontSize: 25,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height:5),
                          Text(
                            "Rain Shower",
                            style: GoogleFonts.poppins(
                              color: textColor,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "28°",
                            style: GoogleFonts.poppins(
                              color: textColor,
                              fontSize: 60,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // Temperature & Hourly Info
              FadeInUp(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ForecastHourlyItem(title: "Temp", value: "28°", textColor: textColor),
                        ForecastHourlyItem(title: "Wind", value: "12km/h", textColor: textColor),
                        ForecastHourlyItem(title: "Humidity", value: "72%", textColor: textColor),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 50),

              // In 7 Days......................
              FadeInLeft(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                      "In 7 Days",
                      style: GoogleFonts.poppins(
                          color: textColor,
                          fontSize: 22,
                          fontWeight: FontWeight.w700
                      )
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // Daily Forecast List....................
              Expanded(
                child: FadeInUp(
                  child: ListView.builder(
                    itemCount: forecastProvider.forecastList.length,
                    itemBuilder: (context, index) {
                      final item = forecastProvider.forecastList[index];
                      return DailyForecastRow(
                        day: item.day,
                        condition: item.condition,
                        temp: item.temp,
                        wind: item.wind,
                        icon: item.icon,
                        textColor: textColor,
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