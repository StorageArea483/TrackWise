import 'package:sqflite/sqflite.dart';
// ignore: depend_on_referenced_packages
import 'package:path/path.dart' as p;

class DatabaseBackend {
  Future<Database> openConnection() async {
    final String dbPath = await getDatabasesPath();
    final String path = p.join(dbPath, 'userExpenses.db');
    final String sql =
        'CREATE TABLE userExpenses(id INTEGER PRIMARY KEY AUTOINCREMENT, total_amount INTEGER NOT NULL, remaining_amount INTEGER NOT NULL, spent_amount INTEGER NOT NULL, expense_amount INTEGER NOT NULL, expense_title TEXT NOT NULL)';
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(sql);
      },
    );
  }

  Future<void> insertData(
    Database db,
    int totalAmount,
    int remainingAmount,
    int spentAmount,
    int expenseAmount,
    String expenseTitle,
  ) async {
    await db.insert('userExpenses', {
      'total_amount': totalAmount,
      'remaining_amount': remainingAmount,
      'spent_amount': spentAmount,
      'expense_amount': expenseAmount,
      'expense_title': expenseTitle,
    });
  }

  Future<int> itemsNumber(Database db) async {
    List<Map<String, Object?>> list = await db.rawQuery(
      'Select COUNT(*) FROM userExpenses',
    );
    int count = Sqflite.firstIntValue(list) ?? 0;
    return count;
  }

  Future<List<Map<String, Object?>>> showData(Database? db, int id) async {
    List<Map<String, Object?>> list = await db!.query(
      'userExpenses',
      where: 'id = ?',
      whereArgs: [id],
    );
    return list;
  }
}
