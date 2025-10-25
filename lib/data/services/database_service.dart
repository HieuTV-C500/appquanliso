import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:finance_manager/data/models/transaction_model.dart';

class DatabaseService {
  static Database? _database;
  static const String _tableName = 'transactions';

  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  static Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'finance_manager.db');
    
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  static Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $_tableName (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        amount REAL NOT NULL,
        type INTEGER NOT NULL,
        category INTEGER NOT NULL,
        date INTEGER NOT NULL,
        description TEXT
      )
    ''');
  }

  static Future<void> insertTransaction(TransactionModel transaction) async {
    final db = await database;
    await db.insert(
      _tableName,
      transaction.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  static Future<List<TransactionModel>> getAllTransactions() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      _tableName,
      orderBy: 'date DESC',
    );
    
    return List.generate(maps.length, (i) {
      return TransactionModel.fromMap(maps[i]);
    });
  }

  static Future<List<TransactionModel>> getTransactionsByDateRange(
    DateTime startDate,
    DateTime endDate,
  ) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      _tableName,
      where: 'date >= ? AND date <= ?',
      whereArgs: [
        startDate.millisecondsSinceEpoch,
        endDate.millisecondsSinceEpoch,
      ],
      orderBy: 'date DESC',
    );
    
    return List.generate(maps.length, (i) {
      return TransactionModel.fromMap(maps[i]);
    });
  }

  static Future<List<TransactionModel>> getTransactionsByType(
    TransactionType type,
  ) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      _tableName,
      where: 'type = ?',
      whereArgs: [type.index],
      orderBy: 'date DESC',
    );
    
    return List.generate(maps.length, (i) {
      return TransactionModel.fromMap(maps[i]);
    });
  }

  static Future<List<TransactionModel>> getTransactionsByCategory(
    TransactionCategory category,
  ) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      _tableName,
      where: 'category = ?',
      whereArgs: [category.index],
      orderBy: 'date DESC',
    );
    
    return List.generate(maps.length, (i) {
      return TransactionModel.fromMap(maps[i]);
    });
  }

  static Future<void> updateTransaction(TransactionModel transaction) async {
    final db = await database;
    await db.update(
      _tableName,
      transaction.toMap(),
      where: 'id = ?',
      whereArgs: [transaction.id],
    );
  }

  static Future<void> deleteTransaction(String id) async {
    final db = await database;
    await db.delete(
      _tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<double> getTotalIncome() async {
    final db = await database;
    final result = await db.rawQuery('''
      SELECT SUM(amount) as total FROM $_tableName 
      WHERE type = ?
    ''', [TransactionType.income.index]);
    
    return result.first['total'] as double? ?? 0.0;
  }

  static Future<double> getTotalExpense() async {
    final db = await database;
    final result = await db.rawQuery('''
      SELECT SUM(amount) as total FROM $_tableName 
      WHERE type = ?
    ''', [TransactionType.expense.index]);
    
    return result.first['total'] as double? ?? 0.0;
  }

  static Future<double> getTotalByCategory(TransactionCategory category) async {
    final db = await database;
    final result = await db.rawQuery('''
      SELECT SUM(amount) as total FROM $_tableName 
      WHERE category = ?
    ''', [category.index]);
    
    return result.first['total'] as double? ?? 0.0;
  }

  static Future<Map<TransactionCategory, double>> getTotalsByCategory() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.rawQuery('''
      SELECT category, SUM(amount) as total FROM $_tableName 
      GROUP BY category
    ''');
    
    Map<TransactionCategory, double> totals = {};
    for (var map in maps) {
      final category = TransactionCategory.values[map['category']];
      totals[category] = map['total'] as double;
    }
    
    return totals;
  }

  static Future<void> closeDatabase() async {
    final db = await database;
    await db.close();
    _database = null;
  }
}