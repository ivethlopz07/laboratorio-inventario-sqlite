import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/producto.dart';

class DatabaseHelper {
  DatabaseHelper._();
  static final DatabaseHelper instance = DatabaseHelper._();
  static const _databaseName = 'inventario.db';
  static const _tableName = 'productos';
  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    try {
      final path = join(await getDatabasesPath(), _databaseName);
      _database = await openDatabase(
        path,
        version: 1,
        onCreate: (db, version) async {
          await db.execute('''
            CREATE TABLE productos (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              nombre TEXT NOT NULL,
              descripcion TEXT,
              precio REAL NOT NULL CHECK (precio >= 0),
              cantidad INTEGER NOT NULL CHECK (cantidad >= 0)
            )
          ''');
        },
      );
      return _database!;
    } catch (error) {
      throw Exception('No se pudo abrir la base de datos: $error');
    }
  }

  Future<int> insertarProducto(Producto producto) async {
    try {
      return await (await database).insert(
        _tableName,
        producto.toMap(incluirId: false),
        conflictAlgorithm: ConflictAlgorithm.abort,
      );
    } catch (error) {
      throw Exception('No se pudo guardar el producto: $error');
    }
  }

  Future<List<Producto>> obtenerProductos() async {
    try {
      final rows = await (await database).query(_tableName, orderBy: 'nombre COLLATE NOCASE ASC');
      return rows.map(Producto.fromMap).toList();
    } catch (error) {
      throw Exception('No se pudieron consultar los productos: $error');
    }
  }

  Future<int> actualizarProducto(Producto producto) async {
    if (producto.id == null) throw ArgumentError('El producto debe tener identificador.');
    try {
      return await (await database).update(
        _tableName,
        producto.toMap(incluirId: false),
        where: 'id = ?',
        whereArgs: [producto.id],
      );
    } catch (error) {
      throw Exception('No se pudo actualizar el producto: $error');
    }
  }

  Future<int> eliminarProducto(int id) async {
    try {
      return await (await database).delete(_tableName, where: 'id = ?', whereArgs: [id]);
    } catch (error) {
      throw Exception('No se pudo eliminar el producto: $error');
    }
  }
}
