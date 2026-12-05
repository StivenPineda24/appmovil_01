import '../database/database_helper.dart';
import '../models/estudiante.dart';

class EstudianteRepository {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<String> generarSiguienteCodigo() async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery(
      'SELECT COUNT(*) AS total FROM estudiantes',
    );
    final total = (rows.first['total'] as int? ?? 0) + 1;
    return 'EST-${total.toString().padLeft(4, '0')}';
  }

  Future<int> insertar(Estudiante est) async {
    final db = await _dbHelper.database;
    return await db.insert('estudiantes', est.toMap());
  }

  Future<List<Estudiante>> listarOrdenado() async {
    final db = await _dbHelper.database;
    final maps = await db.query(
      'estudiantes',
      orderBy: 'nombres_apellidos ASC',
    );
    return maps.map((m) => Estudiante.fromMap(m)).toList();
  }

  Future<List<Estudiante>> buscarPorNombreOCodigo(String consulta) async {
    final db = await _dbHelper.database;
    final filtro = '%${consulta.trim()}%';
    final maps = await db.query(
      'estudiantes',
      where: 'nombres_apellidos LIKE ? OR codigo LIKE ?',
      whereArgs: [filtro, filtro],
      orderBy: 'nombres_apellidos ASC',
    );
    return maps.map((m) => Estudiante.fromMap(m)).toList();
  }

  Future<int> actualizar(Estudiante est) async {
    final db = await _dbHelper.database;
    return await db.update(
      'estudiantes',
      est.toMap(),
      where: 'id = ?',
      whereArgs: [est.id],
    );
  }

  Future<int> eliminar(int id) async {
    final db = await _dbHelper.database;
    return await db.delete(
      'estudiantes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}