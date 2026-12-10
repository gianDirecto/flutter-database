import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite/sqlite_api.dart';
import 'package:path/path.dart';

class Dbhelper {
  static final dbName = 'items.db';
  static int dbVersion = 1;

  static final tbName = 'items';
  static final colId = 'id';
  static final colName = 'name';

  static Future<Database> openDb() async {
    var path = join(await getDatabasesPath(), dbName);
    var sql =
        '''CREATE TABLE IF NOT EXISTS $tbName($colId INTEGER PRIMARY KEY AUTOINCREMENT, $colName TEXT);''';
    var database = await openDatabase(
      path,
      version: dbVersion,
      onCreate: (db, version) async {
        await db.execute(sql);
      },
    );

    return database;
  }

  static Future<int> insertItem(String itemName) async {
    var db = await openDb();

    var id = await db.insert(tbName, {colName: itemName});

    return id;
  }

  static Future<List<Map<String, dynamic>>> getItems() async {
    var db = await openDb();

    var result = await db.query(tbName);

    return result;
  }

  static Future<int> deleteItem(int id) async {
    var db = await openDb();

    var deleteId = await db.delete(
      tbName,
      where: '$colId = ?',
      whereArgs: [id],
    );

    return deleteId;
  }

  static Future<int> updateItem(int id, String newName) async {
    var db = await openDb();
    var updatedId = await db.update(
      tbName,
      {colName: newName},
      where: '$colId = ?',
      whereArgs: [id],
    );

    return updatedId;
  }
}
