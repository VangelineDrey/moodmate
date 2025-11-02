import 'package:flutter/material.dart';
import '../models/mood_model.dart';

class MoodCard extends StatelessWidget {
  final Mood mood;
  final bool selected;
  final VoidCallback onTap;

  const MoodCard({required this.mood, required this.onTap, this.selected = false, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final border = selected ? Border.all(color: mood.primary, width: 2) : null;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 250),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          gradient: RadialGradient(colors: [mood.primary.withOpacity(0.12), Colors.white]),
          borderRadius: BorderRadius.circular(14),
          border: border,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0,2))],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(mood.emoji, style: TextStyle(fontSize: 28)),
            SizedBox(height: 8),
            Text(mood.label, style: TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
