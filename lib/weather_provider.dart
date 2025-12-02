
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:weather_app/weather_model.dart';
class WeatherProvider with ChangeNotifier {
  WeatherModel _weather = WeatherModel(
    city: "Unknown",
    date: "Today",
    condition: "Thunder Overcast",
    temperature: 36,
    temp: 28,
    wind: "13km/h",
    humidity: "84%",
  );

  String _currentLocation = "location...";

  WeatherProvider() {
    _init();
  }

  WeatherModel get weather => _weather;
  String get currentLocation => _currentLocation;

  List<Map<String, dynamic>> get hourlyForecast => [
    {"time": "2:00 AM", "temp": "36°", "icon": "assets/image/w1.PNG"},
    {"time": "3:00 AM", "temp": "28°", "icon":"assets/image/cloud.PNG"},
    {"time": "4:00 AM", "temp": "18°", "icon": "assets/image/rainny.PNG"},
    {"time": "5:00 AM", "temp": "22°", "icon": "assets/image/thunder.PNG"},
    {"time": "6:00 AM", "temp": "30°", "icon": "assets/image/snow.PNG"},
  ];

  Future<void> _init() async {
    await _getUserLocation();
  }

  Future<void> _getUserLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        _currentLocation = "Location services are disabled.";
        notifyListeners();
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          _currentLocation = "Location permission denied.";
          notifyListeners();
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        _currentLocation = "Location permanently denied.";
        notifyListeners();
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      List<Placemark> placemarks = await placemarkFromCoordinates(
          position.latitude, position.longitude);

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        _currentLocation = "${place.locality}, ${place.country}";
        _weather = _weather.copyWith(city: _currentLocation);
      }
    } catch (e) {
      _currentLocation = "Failed to fetch location";
    }

    notifyListeners();
  }
}