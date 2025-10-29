import 'package:sqflite/sqflite.dart';
import '../db_helper/database_connection.dart';

class Repository {
  final DatabaseConnection _databaseConnection = DatabaseConnection();
  static Database? _database;

  Future<Database?> get database async {
    if (_database != null) return _database;
    _database = await _databaseConnection.setDatabase();
    return _database;
  }

  Future<int?> insertData(String table, Map<String, dynamic> data) async {
    var db = await database;
    return await db?.insert(table, data);
  }

  Future<List<Map<String, dynamic>>?> readData(String table) async {
    var db = await database;
    return await db?.query(table);
  }

  Future<int?> updateData(String table, Map<String, dynamic> data) async {
    var db = await database;
    return await db?.update(table, data, where: 'id = ?', whereArgs: [data['id']]);
  }

  Future<int?> deleteDataById(String table, int id) async {
    var db = await database;
    return await db?.delete(table, where: 'id = ?', whereArgs: [id]);
  }
}
