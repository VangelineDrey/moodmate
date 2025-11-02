import 'package:flutter/material.dart';
import '../models/mood_model.dart';
import '../theme/app_theme.dart';
import '../models/quote_model.dart';

class MoodProvider extends ChangeNotifier {
  MoodType? _selected;
  List<Quote> _moodQuotes = [];

  MoodType? get selected => _selected;
  List<Quote> get moodQuotes => _moodQuotes;

  final Map<MoodType, Mood> moods = {
    MoodType.happy: Mood(type: MoodType.happy, label: 'Happy', emoji: '😊', primary: AppColors.pastelYellow, secondary: AppColors.pastelPeach),
    MoodType.calm: Mood(type: MoodType.calm, label: 'Calm', emoji: '🌸', primary: AppColors.pastelLavender, secondary: AppColors.pastelMint),
    MoodType.energized: Mood(type: MoodType.energized, label: 'Energized', emoji: '⚡', primary: AppColors.pastelMint, secondary: AppColors.pastelYellow),
    MoodType.tired: Mood(type: MoodType.tired, label: 'Tired', emoji: '😴', primary: AppColors.pastelBlue, secondary: AppColors.pastelLavender),
    MoodType.anxious: Mood(type: MoodType.anxious, label: 'Anxious', emoji: '💗', primary: AppColors.pastelPink, secondary: AppColors.pastelPeach),
    MoodType.focused: Mood(type: MoodType.focused, label: 'Focused', emoji: '🎯', primary: AppColors.pastelBlue, secondary: AppColors.pastelMint),
  };

  void select(MoodType type) {
    _selected = type;
    notifyListeners();
  }

  void setQuotesForMood(List<Quote> quotes) {
    _moodQuotes = quotes;
    notifyListeners();
  }

  void clearQuotes() {
    _moodQuotes = [];
    notifyListeners();
  }

  // convenience
  Mood? get selectedMood => _selected != null ? moods[_selected!] : null;
}
