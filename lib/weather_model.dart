
class WeatherModel {
  final String city;
  final String date;
  final String condition;
  final int temperature;
  final int temp;
  final String wind;
  final String humidity;
  final double latitude;
  final double longitude;

  WeatherModel({
    required this.city,
    required this.date,
    required this.condition,
    required this.temperature,
    required this.temp,
    required this.wind,
    required this.humidity,
    this.latitude = 0.0,
    this.longitude = 0.0,
  });

  WeatherModel copyWith({
    String? city,
    String? date,
    String? condition,
    int? temperature,
    int? temp,
    String? wind,
    String? humidity,
    double? latitude,
    double? longitude,
  }) {
    return WeatherModel(
      city: city ?? this.city,
      date: date ?? this.date,
      condition: condition ?? this.condition,
      temperature: temperature ?? this.temperature,
      temp: temp ?? this.temp,
      wind: wind ?? this.wind,
      humidity: humidity ?? this.humidity,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}
