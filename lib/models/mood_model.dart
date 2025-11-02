import 'package:flutter/material.dart';
enum MoodType { happy, calm, energized, tired, anxious, focused }

class Mood {
  final MoodType type;
  final String label;
  final String emoji;
  final Color primary;
  final Color secondary;

  Mood({
    required this.type,
    required this.label,
    required this.emoji,
    required this.primary,
    required this.secondary,
  });
}
