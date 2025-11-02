import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';

class WeatherProvider extends ChangeNotifier {
  final WeatherService _service;
  Weather? weather;
  bool loading = false;
  String? error;

  WeatherProvider(this._service);

  Future<void> loadWeather(String city) async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      final w = await _service.fetchWeatherByCity(city);
      weather = w;
    } catch (e) {
      error = e.toString();
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
