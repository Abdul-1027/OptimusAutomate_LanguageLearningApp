// utils/database_helper.dart

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/word_model.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'language_app.db');
    return openDatabase(path, version: 1, onCreate: _createTables);
  }

  Future<void> _createTables(Database db, int version) async {
    await db.execute('''
      CREATE TABLE words (
        id TEXT PRIMARY KEY,
        word TEXT NOT NULL,
        translation TEXT NOT NULL,
        example TEXT NOT NULL,
        language TEXT NOT NULL,
        category TEXT NOT NULL,
        isLearned INTEGER NOT NULL DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE quiz_results (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        language TEXT NOT NULL,
        score INTEGER NOT NULL,
        total INTEGER NOT NULL,
        date TEXT NOT NULL
      )
    ''');

    await _seedData(db);
  }

  Future<void> _seedData(Database db) async {
    final words = [
      // Spanish
      {'id': 's1', 'word': 'Hola', 'translation': 'Hello', 'example': 'Hola, ¿cómo estás? (Hello, how are you?)', 'language': 'Spanish', 'category': 'Greetings', 'isLearned': 0},
      {'id': 's2', 'word': 'Gracias', 'translation': 'Thank you', 'example': 'Gracias por tu ayuda. (Thank you for your help.)', 'language': 'Spanish', 'category': 'Greetings', 'isLearned': 0},
      {'id': 's3', 'word': 'Por favor', 'translation': 'Please', 'example': 'Por favor, dame agua. (Please give me water.)', 'language': 'Spanish', 'category': 'Greetings', 'isLearned': 0},
      {'id': 's4', 'word': 'Casa', 'translation': 'House', 'example': 'Mi casa es grande. (My house is big.)', 'language': 'Spanish', 'category': 'Places', 'isLearned': 0},
      {'id': 's5', 'word': 'Agua', 'translation': 'Water', 'example': 'Necesito agua. (I need water.)', 'language': 'Spanish', 'category': 'Food', 'isLearned': 0},
      {'id': 's6', 'word': 'Amigo', 'translation': 'Friend', 'example': 'Él es mi amigo. (He is my friend.)', 'language': 'Spanish', 'category': 'People', 'isLearned': 0},
      {'id': 's7', 'word': 'Bueno', 'translation': 'Good', 'example': 'Eso es bueno. (That is good.)', 'language': 'Spanish', 'category': 'Adjectives', 'isLearned': 0},
      {'id': 's8', 'word': 'Comer', 'translation': 'To eat', 'example': 'Quiero comer pizza. (I want to eat pizza.)', 'language': 'Spanish', 'category': 'Verbs', 'isLearned': 0},
      // French
      {'id': 'f1', 'word': 'Bonjour', 'translation': 'Hello / Good morning', 'example': 'Bonjour, comment ça va? (Hello, how are you?)', 'language': 'French', 'category': 'Greetings', 'isLearned': 0},
      {'id': 'f2', 'word': 'Merci', 'translation': 'Thank you', 'example': 'Merci beaucoup! (Thank you very much!)', 'language': 'French', 'category': 'Greetings', 'isLearned': 0},
      {'id': 'f3', 'word': 'S\'il vous plaît', 'translation': 'Please', 'example': 'S\'il vous plaît, aidez-moi. (Please help me.)', 'language': 'French', 'category': 'Greetings', 'isLearned': 0},
      {'id': 'f4', 'word': 'Maison', 'translation': 'House', 'example': 'C\'est ma maison. (This is my house.)', 'language': 'French', 'category': 'Places', 'isLearned': 0},
      {'id': 'f5', 'word': 'Eau', 'translation': 'Water', 'example': 'Je veux de l\'eau. (I want water.)', 'language': 'French', 'category': 'Food', 'isLearned': 0},
      {'id': 'f6', 'word': 'Ami', 'translation': 'Friend', 'example': 'Il est mon ami. (He is my friend.)', 'language': 'French', 'category': 'People', 'isLearned': 0},
      {'id': 'f7', 'word': 'Bon', 'translation': 'Good', 'example': 'C\'est bon. (That is good.)', 'language': 'French', 'category': 'Adjectives', 'isLearned': 0},
      {'id': 'f8', 'word': 'Manger', 'translation': 'To eat', 'example': 'Je veux manger. (I want to eat.)', 'language': 'French', 'category': 'Verbs', 'isLearned': 0},
      // Arabic
      {'id': 'a1', 'word': 'مرحبا', 'translation': 'Hello (Marhaba)', 'example': 'مرحبا، كيف حالك؟ (Hello, how are you?)', 'language': 'Arabic', 'category': 'Greetings', 'isLearned': 0},
      {'id': 'a2', 'word': 'شكراً', 'translation': 'Thank you (Shukran)', 'example': 'شكراً جزيلاً (Thank you very much)', 'language': 'Arabic', 'category': 'Greetings', 'isLearned': 0},
      {'id': 'a3', 'word': 'من فضلك', 'translation': 'Please (Min Fadlak)', 'example': 'من فضلك ساعدني (Please help me)', 'language': 'Arabic', 'category': 'Greetings', 'isLearned': 0},
      {'id': 'a4', 'word': 'بيت', 'translation': 'House (Bayt)', 'example': 'هذا بيتي (This is my house)', 'language': 'Arabic', 'category': 'Places', 'isLearned': 0},
      {'id': 'a5', 'word': 'ماء', 'translation': 'Water (Maa)', 'example': 'أريد ماء (I want water)', 'language': 'Arabic', 'category': 'Food', 'isLearned': 0},
      {'id': 'a6', 'word': 'صديق', 'translation': 'Friend (Sadiq)', 'example': 'هو صديقي (He is my friend)', 'language': 'Arabic', 'category': 'People', 'isLearned': 0},
    ];

    for (final word in words) {
      await db.insert('words', word);
    }
  }

  Future<List<WordModel>> getAllWords(String language) async {
    final db = await database;
    final maps = await db.query('words',
        where: 'language = ?', whereArgs: [language]);
    return maps.map((m) => WordModel.fromMap(m)).toList();
  }

  Future<List<WordModel>> getWordsByCategory(
      String language, String category) async {
    final db = await database;
    final maps = await db.query('words',
        where: 'language = ? AND category = ?',
        whereArgs: [language, category]);
    return maps.map((m) => WordModel.fromMap(m)).toList();
  }

  Future<void> markAsLearned(String id, bool learned) async {
    final db = await database;
    await db.update('words', {'isLearned': learned ? 1 : 0},
        where: 'id = ?', whereArgs: [id]);
  }

  Future<void> saveQuizResult(
      String language, int score, int total) async {
    final db = await database;
    await db.insert('quiz_results', {
      'language': language,
      'score': score,
      'total': total,
      'date': DateTime.now().toIso8601String(),
    });
  }

  Future<List<Map<String, dynamic>>> getQuizResults() async {
    final db = await database;
    return db.query('quiz_results', orderBy: 'date DESC', limit: 10);
  }

  Future<int> getLearnedCount(String language) async {
    final db = await database;
    final result = await db.rawQuery(
        'SELECT COUNT(*) as count FROM words WHERE language = ? AND isLearned = 1',
        [language]);
    return result.first['count'] as int;
  }

  Future<int> getTotalCount(String language) async {
    final db = await database;
    final result = await db.rawQuery(
        'SELECT COUNT(*) as count FROM words WHERE language = ?',
        [language]);
    return result.first['count'] as int;
  }
}