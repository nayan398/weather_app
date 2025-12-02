
import 'package:flutter/material.dart';

class ForecastModel {
  final String day;
  final String condition;
  final String temp;
  final String wind;
  final dynamic icon;

  ForecastModel({
    required this.day,
    required this.condition,
    required this.temp,
    required this.wind,
    required this.icon,
  });
}
