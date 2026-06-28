// providers/language_provider.dart

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/word_model.dart';
import '../utils/database_helper.dart';

class LanguageProvider with ChangeNotifier {
  final _db = DatabaseHelper();

  String _selectedLanguage = 'Spanish';
  List<WordModel> _words = [];
  bool _isLoading = false;
  int _learnedCount = 0;
  int _totalCount = 0;

  String get selectedLanguage => _selectedLanguage;
  List<WordModel> get words => _words;
  bool get isLoading => _isLoading;
  int get learnedCount => _learnedCount;
  int get totalCount => _totalCount;

  double get progress =>
      _totalCount == 0 ? 0 : _learnedCount / _totalCount;

  List<String> get categories {
    return _words.map((w) => w.category).toSet().toList()..sort();
  }

  List<WordModel> getWordsByCategory(String category) {
    return _words.where((w) => w.category == category).toList();
  }

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _selectedLanguage = prefs.getString('language') ?? 'Spanish';
    await loadWords();
  }

  Future<void> loadWords() async {
    _isLoading = true;
    notifyListeners();
    _words = await _db.getAllWords(_selectedLanguage);
    _learnedCount = await _db.getLearnedCount(_selectedLanguage);
    _totalCount = await _db.getTotalCount(_selectedLanguage);
    _isLoading = false;
    notifyListeners();
  }

  Future<void> setLanguage(String language) async {
    _selectedLanguage = language;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', language);
    await loadWords();
  }

  Future<void> toggleLearned(String id, bool learned) async {
    await _db.markAsLearned(id, learned);
    final idx = _words.indexWhere((w) => w.id == id);
    if (idx >= 0) {
      _words[idx].isLearned = learned;
      _learnedCount = await _db.getLearnedCount(_selectedLanguage);
      notifyListeners();
    }
  }

  Future<void> saveQuizResult(int score, int total) async {
    await _db.saveQuizResult(_selectedLanguage, score, total);
  }

  Future<List<Map<String, dynamic>>> getQuizHistory() async {
    return _db.getQuizResults();
  }

  List<QuizQuestion> generateQuiz({int count = 5}) {
    if (_words.length < 4) return [];
    final shuffled = List<WordModel>.from(_words)..shuffle();
    final selected = shuffled.take(count).toList();
    final allTranslations = _words.map((w) => w.translation).toList();

    return selected.map((word) {
      final wrongOptions = List<String>.from(allTranslations)
        ..remove(word.translation)
        ..shuffle();
      final options = [word.translation, ...wrongOptions.take(3)]
        ..shuffle();
      return QuizQuestion(
        word: word,
        options: options,
        correctAnswer: word.translation,
      );
    }).toList();
  }
}