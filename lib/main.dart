import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme/app_theme.dart';
import 'services/weather_service.dart';
import 'services/quote_service.dart';
import 'providers/weather_provider.dart';
import 'providers/mood_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(MoodMateApp());
}

class MoodMateApp extends StatelessWidget {
  MoodMateApp({Key? key}) : super(key: key);

  // ✅ Masukkan API key kamu di sini
  final weatherService = WeatherService();
  final quoteService = QuoteService();

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MoodProvider()),
        ChangeNotifierProvider(create: (_) => WeatherProvider(weatherService)),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'MoodMate',
        theme: ThemeData(
          scaffoldBackgroundColor: AppColors.background,
          primaryColor: AppColors.pastelBlue,
          textTheme: const TextTheme(
            bodyMedium: TextStyle(color: AppColors.textPrimary),
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,
            elevation: 0,
            iconTheme: IconThemeData(color: AppColors.textPrimary),
          ),
        ),
        home: HomeScreen(quoteService: quoteService),
      ),
    );
  }
}
