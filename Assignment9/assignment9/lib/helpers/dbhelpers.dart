import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class Dbhelpers {
  // DB constant
  static const dbName = 'practice1.db';
  static int dbVersion = 1;

  // table constants
  static const tbName = 'practice';
  static const colId = 'id';
  static const colItemName = 'name';

  static Future<Database> openDb() async {
    // the path
    var path = join(await getDatabasesPath(), dbName);

    // the sql on creating the table
    var sql =
        '''CREATE TABLE IF NOT EXISTS $tbName (
      $colId INTEGER PRIMARY KEY AUTOINCREMENT,
      $colItemName TEXT
    );''';

    // create the database
    var database = await openDatabase(
      path,
      version: dbVersion,
      onCreate: (db, version) {
        db.execute(sql);
      },
    );
    return database;
  }

  static Future<int> insertItem(String itemName) async {
    var db = await openDb();

    int id = await db.insert(tbName, {colItemName: itemName});

    return id;
  }

  static Future<List<Map<String, dynamic>>> getItems() async {
    var db = await openDb();

    var result = await db.query(tbName, columns: [colItemName]);

    return result;
  }

  static Future<int> deleteAllItems() async {
    var db = await openDb();

    var id = await db.delete(tbName);

    return id;
  }

  static Future<int> deleteItemsLahat(int id) async {
    var db = await openDb();

    var ids = await db.delete(tbName, where: '$colId = ?', whereArgs: [id]);

    return ids;
  }
}
