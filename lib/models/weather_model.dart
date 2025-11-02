class Weather {
  final double tempC;
  final String condition;
  final int humidity;
  final double windKph;
  final double uvIndex;

  Weather({
    required this.tempC,
    required this.condition,
    required this.humidity,
    required this.windKph,
    required this.uvIndex,
  });

  factory Weather.fromOpenWeatherMap(Map<String, dynamic> json) {
    return Weather(
      tempC: (json['main']['temp'] as num).toDouble(),
      condition: json['weather'][0]['description'],
      humidity: (json['main']['humidity'] as num).toInt(),
      windKph: (json['wind']['speed'] as num).toDouble(),
      // OpenWeatherMap endpoint "weather" tidak punya UV index bawaan
      uvIndex: 3.0,
    );
  }
}
