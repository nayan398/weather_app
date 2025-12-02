import 'package:flutter/material.dart';
import 'forecast_model.dart';

class ForecastProvider with ChangeNotifier {
  final List<ForecastModel> _forecastList = [
    ForecastModel(day: "Tue", condition: "Rainy", temp: "+14°", wind: "32km/h", icon: "assets/image/rainny.PNG"),
    ForecastModel(day: "Wed", condition: "Thunder", temp: "+27°", wind: "10km/h", icon:"assets/image/thunder.PNG"),
    ForecastModel(day: "Thu", condition: "Cloud", temp: "-12°", wind: "11km/h", icon: "assets/image/cloud.PNG"),
    ForecastModel(day: "Fri", condition: "Sunny", temp: "+14°", wind: "36km/h", icon: "assets/image/sunny.PNG"),
    ForecastModel(day: "Sat", condition: "Snow", temp: "+27°", wind: "24km/h", icon: "assets/image/snow.PNG"),
  ];

  List<ForecastModel> get forecastList => _forecastList;
}