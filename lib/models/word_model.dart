// models/word_model.dart

class WordModel {
  final String id;
  final String word;
  final String translation;
  final String example;
  final String language;
  final String category;
  bool isLearned;

  WordModel({
    required this.id,
    required this.word,
    required this.translation,
    required this.example,
    required this.language,
    required this.category,
    this.isLearned = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'word': word,
      'translation': translation,
      'example': example,
      'language': language,
      'category': category,
      'isLearned': isLearned ? 1 : 0,
    };
  }

  factory WordModel.fromMap(Map<String, dynamic> map) {
    return WordModel(
      id: map['id'],
      word: map['word'],
      translation: map['translation'],
      example: map['example'],
      language: map['language'],
      category: map['category'],
      isLearned: map['isLearned'] == 1,
    );
  }
}

class QuizQuestion {
  final WordModel word;
  final List<String> options;
  final String correctAnswer;

  QuizQuestion({
    required this.word,
    required this.options,
    required this.correctAnswer,
  });
}