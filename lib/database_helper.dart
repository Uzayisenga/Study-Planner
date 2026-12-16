
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  DatabaseHelper._init();


  Future<Database>? _database;


  Future<Database> initDatabase() {
    return _database ??= openDatabase(
      'study_planner.db',
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE goals (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            subject TEXT NOT NULL,
            hours INTEGER NOT NULL,
            done INTEGER NOT NULL
          )
        ''');
      },
    );
  }

  Future<int> insertGoal(Map<String, dynamic> goal) async {
    final db = await initDatabase();

    return await db.insert('goals', {
      'subject': goal['subject'],
      'hours': goal['hours'],
      'done': (goal['done'] as bool) ? 1 : 0,
    });
  }

  Future<List<Map<String, dynamic>>> getGoals() async {
    final db = await initDatabase();

    final results = await db.query('goals', orderBy: 'id ASC');

    return results.map((goal) {
      return {
        'id': goal['id'],
        'subject': goal['subject'],
        'hours': goal['hours'],
        'done': goal['done'] == 1,
      };
    }).toList();
  }


  Future<int> updateGoal(int id, bool done) async {
    final db = await initDatabase();

    return await db.update(
      'goals',
      {'done': done ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }


  Future<int> deleteGoal(int id) async {
    final db = await initDatabase();

    return await db.delete(
      'goals',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
