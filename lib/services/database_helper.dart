import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/cart_item.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  // Lấy database (singleton)
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('cart.db');
    return _database!;
  }

  // Khởi tạo database
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  // Tạo bảng
  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE cart_items (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        price REAL,
        quantity INTEGER,
        discount REAL
      )
    ''');
  }

  // ---------------- CRUD ----------------

  // Insert
  Future<int> insertItem(CartItem item) async {
    final db = await instance.database;
    return await db.insert('cart_items', item.toMap());
  }

  // Get all
  Future<List<CartItem>> getAllItems() async {
    final db = await instance.database;
    final result = await db.query('cart_items');

    return result.map((map) => CartItem.fromMap(map)).toList();
  }

  // Update
  Future<int> updateItem(CartItem item) async {
    final db = await instance.database;
    return await db.update(
      'cart_items',
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }

  // Delete
  Future<int> deleteItem(int id) async {
    final db = await instance.database;
    return await db.delete(
      'cart_items',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}