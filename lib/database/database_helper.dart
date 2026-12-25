import 'package:newday/data/seed_habits.dart';
import 'package:newday/models/habit/habit.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('newday.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE habits (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        is_good INTEGER NOT NULL,
        icon TEXT NOT NULL,
        streak INTEGER NOT NULL DEFAULT 0,
        completed_today INTEGER NOT NULL DEFAULT 0,
        day TEXT NOT NULL
      )
    ''');

    //insert habits
    for (final habit in seedHabits) {
      await db.insert('habits', habit.toMap());
    }
  }


  //======================= HABIT =======================
  Future<int> createHabit(Habit habit) async {
    final db = await database;
    return db.insert('habits', habit.toMap());
  }

  Future<List<Habit>> getHabits() async {
    final db = await database;
    final rows = await db.query('habits', orderBy: 'id');
    return rows.map(Habit.fromMap).toList();
  }

  Future<int> updateHabit(Habit habit) async {
    final db = await database;
    return db.update('habits', habit.toMap(),
        where: 'id = ?', whereArgs: [habit.id]);
  }

  Future<int> deleteHabit(int id) async {
    final db = await database;
    return db.delete('habits', where: 'id = ?', whereArgs: [id]);
  }
}