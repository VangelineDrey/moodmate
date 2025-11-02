import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {
  // api key pribadi dari OpenWeatherMap
  static const String _apiKey = 'e53e2566f142a2ecb592dfdb8c0a6a80';

  Future<Weather> fetchWeatherByCity(String city) async {
    // Mengambil data cuaca berdasarkan nama kota
    final url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$_apiKey&units=metric&lang=en',
    );

    final res = await http.get(url);

    // cek error dari API
    if (res.statusCode == 401) {
      throw Exception('API key salah atau belum aktif (Error 401).');
    } else if (res.statusCode != 200) {
      throw Exception('Weather API error: ${res.statusCode}');
    }

    final json = jsonDecode(res.body) as Map<String, dynamic>;
    return Weather.fromOpenWeatherMap(json);
  }
}
