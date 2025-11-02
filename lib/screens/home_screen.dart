import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/mood_provider.dart';
import '../providers/weather_provider.dart';
import '../services/quote_service.dart';
import '../widgets/quote_card.dart';
import '../theme/app_theme.dart';
import 'mood_selector_page.dart';

class HomeScreen extends StatefulWidget {
  final QuoteService quoteService;

  const HomeScreen({required this.quoteService, Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Memanggil data cuaca pertama kali ketika halaman dimuat
    Future.microtask(() {
      Provider.of<WeatherProvider>(context, listen: false).loadWeather("Jakarta");
    });
  }

  @override
  Widget build(BuildContext context) {
    // mengambil data dari provider (mood & weather)
    final weatherProv = Provider.of<WeatherProvider>(context);
    final moodProv = Provider.of<MoodProvider>(context);
    final mood = moodProv.selectedMood;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.gradientStart, AppColors.gradientEnd],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Header MoodMate & refresh button
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "MoodMate",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.refresh_rounded,
                          color: AppColors.textPrimary),
                      onPressed: () => weatherProv.loadWeather("Jakarta"),
                    ),
                  ],
                ),

                const SizedBox(height: 6),
                // Menampilkan tanggal hari ini
                Text(
                  _getFormattedDate(),
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),

                const SizedBox(height: 16),

                // Mood Button akan redirect ke mood_selector_page
                ElevatedButton.icon(
                  onPressed: () async {
                    final changed = await Navigator.of(context).push<bool>(
                      MaterialPageRoute(
                        builder: (_) =>
                            MoodSelectorPage(quoteService: widget.quoteService),
                      ),
                    );
                    if (changed == true) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Mood updated 💫')),
                      );
                    }
                  },
                  icon: Text(mood?.emoji ?? "😊",
                      style: const TextStyle(fontSize: 20)),
                  label: Text(
                    mood?.label != null
                        ? "Feeling ${mood!.label}"
                        : "Set your mood",
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: AppColors.pastelYellow.withOpacity(0.8),
                    foregroundColor: AppColors.textPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 12),
                  ),
                ),

                const SizedBox(height: 24),

                // Weather Card (menampilkan data cuaca)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        AppColors.cardGradientStart,
                        AppColors.cardGradientEnd
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.pastelBlue.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  // Menampilkan indikator loading, error, atau data cuaca
                  child: weatherProv.loading
                      ? const Center(child: CircularProgressIndicator())
                      : weatherProv.error != null
                      ? Text(
                    'Weather error: ${weatherProv.error}',
                    style: const TextStyle(color: AppColors.error),
                  )
                      : weatherProv.weather == null
                      ? const Text('No weather data available.',
                      style: TextStyle(
                          color: AppColors.textSecondary))
                      : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Your Happy Place, Jakarta",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 10),
                      // Data suhu dan icon untuk cuaca
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(
                                "${weatherProv.weather!.tempC.toStringAsFixed(0)}°",
                                style: const TextStyle(
                                  fontSize: 42,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              Text(
                                weatherProv.weather!.condition,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color:
                                  AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                          Icon(
                            Icons.cloud_outlined,
                            size: 60,
                            color: AppColors.weatherIcon,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      // Detail cuaca (kelembapan, angin, UV)
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          _buildWeatherInfo("Humidity",
                              "${weatherProv.weather!.humidity}%"),
                          _buildWeatherInfo(
                              "Wind",
                              "${weatherProv.weather!.windKph} km/h"),
                          _buildWeatherInfo("UV Index",
                              "${weatherProv.weather!.uvIndex}"),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // Daily Inspiration
                const Text(
                  "Daily Inspiration",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),

                // Menampilkan daftar quotes dari API dengan FutureBuilder
                FutureBuilder<List>(
                  future: widget.quoteService.fetchQuotes(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (snapshot.hasError) {
                      return const Text('Error loading quotes.',
                          style: TextStyle(color: AppColors.error));
                    }

                    // Menampilkan maksimal 3 quotes
                    final quotes = snapshot.data ?? [];
                    final limitedQuotes = quotes.take(3).toList();

                    return Column(
                      children: List.generate(
                        limitedQuotes.length,
                            (index) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: QuoteCard(quote: limitedQuotes[index]),
                        ),
                      ),
                    );
                  },
                ),

                // Pesan penutup
                const SizedBox(height: 24),
                const Text(
                  "Remember, you're doing amazing! 🌻✨",
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget untuk menampilkan label dan nilai informasi cuaca
  Widget _buildWeatherInfo(String label, String value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
      ],
    );
  }

  // Mengubah tanggal menjadi format yang lebih mudah dibaca
  String _getFormattedDate() {
    final now = DateTime.now();
    final weekday = [
      'Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'
    ][now.weekday % 7];
    final month = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ][now.month - 1];
    return "$weekday, $month ${now.day}, ${now.year}";
  }
}
