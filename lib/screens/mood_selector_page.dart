import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/mood_provider.dart';
import '../widgets/mood_card.dart';
import '../services/quote_service.dart';
import '../theme/app_theme.dart';

class MoodSelectorPage extends StatelessWidget {
  final QuoteService quoteService;
  const MoodSelectorPage({required this.quoteService, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Mengambil data mood dari provider
    final moodProv = Provider.of<MoodProvider>(context);

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'How are you feeling today?',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.gradientStart, AppColors.gradientEnd],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 8),
                const Text(
                  "Select your mood and we'll tailor your experience ✨",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 28),

                // Menampilkan daftar pilihan mood
                Expanded(
                  child: GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.05,
                    children: moodProv.moods.values.map((m) {
                      final selected = moodProv.selected == m.type;
                      return MoodCard(
                        mood: m,
                        selected: selected,
                        onTap: () => moodProv.select(m.type),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 16),

                // Button "Set Mood"
                GestureDetector(
                  onTap: moodProv.selected == null
                      ? null
                      : () async {
                    try {
                      final quotes = await quoteService.fetchQuotes();
                      moodProv.setQuotesForMood(quotes);
                    } catch (e) {
                      final key = moodProv.selected!.name;
                      moodProv.setQuotesForMood(
                        [quoteService.localQuoteForMood(key)],
                      );
                    }
                    Navigator.of(context).pop(true);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      gradient: moodProv.selected == null
                          ? const LinearGradient(
                        colors: [Colors.grey, Colors.grey],
                      )
                          : const LinearGradient(
                        colors: [AppColors.pastelBlue, AppColors.pastelPurple],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.pastelBlue.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      "Set Mood",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 14),
                const Text(
                  "Great choice! Let’s personalize your experience 🌈",
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
