import 'package:sqflite/sqflite.dart';
import 'package:sqflite/sqlite_api.dart';
import 'package:path/path.dart';

class Dbhelpers {
  static const dbName = 'practice.db';
  static const dbVersion = 1;

  static const tbProducts = 'products';
  static const colId = 'id';
  static const colSku = 'sku';
  static const colName = 'name';
  static const colDesc = 'description';
  static const colPrice = 'price';
  static const colDiscPrice = 'discountedPrice';
  static const colQty = 'quantity';
  static const colManufacturer = 'manufacturer';

  static Future<Database> openDb() async {
    var path = join(await getDatabasesPath(), dbName);
    var sql =
        '''CREATE TABLE IF NOT EXISTS $tbProducts (
      $colId INTEGER PRIMARY KEY AUTOINCREMENT,
      $colSku TEXT,
      $colName TEXT,
      $colDesc TEXT,
      $colPrice DECIMAL,
      $colDiscPrice DECIMAL,
      $colQty INTEGER,
      $colManufacturer TEXT
    );''';

    var database = await openDatabase(
      path,
      version: dbVersion,

      onCreate: (db, version) async {
        await db.execute(sql);
      },
    );
    return database;
  }

  static Future<int> insertProduct(Map<String, dynamic> product) async {
    var db = await openDb();
    return await db.insert(tbProducts, product);
  }

  static Future<List<Map<String, dynamic>>> getProducts() async {
    var db = await openDb();
    return await db.query(tbProducts);
  }

  static Future<int> updateProduct(int id, Map<String, dynamic> product) async {
    var db = await openDb();
    return await db.update(
      tbProducts,
      product,
      where: '$colId = ?',
      whereArgs: [id],
    );
  }

  static Future<int> deleteProduct(int id) async {
    var db = await openDb();
    return await db.delete(tbProducts, where: '$colId = ?', whereArgs: [id]);
  }
}
