import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/quote_model.dart';

class QuoteService {
  // Mengambil quotes dari API publik (zenquotes.io)
  Future<List<Quote>> fetchQuotes() async {
    final url = Uri.parse('https://zenquotes.io/api/quotes');
    final res = await http.get(url);

    // Ketika API error 404/500
    if (res.statusCode != 200) {
      // fallback dummy quotes supaya tetap ada data ketika api tidak bisa di fetch
      return [
        Quote(text: "Keep going — small steps count.", author: "MoodMate"),
        Quote(text: "Breathe. You’re doing great.", author: "MoodMate"),
        Quote(text: "Happiness grows from within.", author: "MoodMate"),
      ];
    }

    final body = jsonDecode(res.body);
    if (body is List) {
      return body.take(3).map((q) => Quote.fromJson(q)).toList();
    }
    throw Exception('Unexpected quote format');
  }

  // Local quote yang disesuaikan sesuai mood
  Quote localQuoteForMood(String moodKey) {
    final map = {
      'happy': Quote(text: 'Smile, you are blooming.', author: 'MoodMate'),
      'calm': Quote(text: 'Breathe. Let go. Be still.', author: 'MoodMate'),
      'energized': Quote(text: 'Let your energy move mountains.', author: 'MoodMate'),
      'tired': Quote(text: 'Rest is part of progress.', author: 'MoodMate'),
      'anxious': Quote(text: 'This feeling is temporary.', author: 'MoodMate'),
      'focused': Quote(text: 'Focus fuels progress.', author: 'MoodMate'),
    };
    // fallback jika mood tidak ada ditemukan
    return map[moodKey] ?? Quote(text: 'Be present.', author: 'MoodMate');
  }
}
