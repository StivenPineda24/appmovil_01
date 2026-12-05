import '../models/estudiante.dart';
import '../repository/estudiante_repository.dart';

class EstudianteController {
  final EstudianteRepository _repo = EstudianteRepository();

  Future<List<Estudiante>> cargarEstudiantes({String filtro = ''}) async {
    if (filtro.trim().isEmpty) {
      return await _repo.listarOrdenado();
    }
    return await _repo.buscarPorNombreOCodigo(filtro);
  }

  Future<String?> guardarEstudiante({
    Estudiante? editando,
    required String nombresApellidos,
    required String edadTexto,
    required String carrera,
    required String celular,
  }) async {
    final nombre = nombresApellidos.trim();
    final prof = carrera.trim();
    final tel = celular.trim();
    final edad = int.tryParse(edadTexto.trim());

    if (nombre.isEmpty || prof.isEmpty || tel.isEmpty || edad == null || edad <= 0) {
      return 'Completa todos los campos con una edad válida.';
    }

    if (editando == null) {
      final codigoGenerado = await _repo.generarSiguienteCodigo();
      final nuevo = Estudiante(
        codigo: codigoGenerado,
        nombresApellidos: nombre,
        edad: edad,
        carrera: prof,
        celular: tel,
      );
      await _repo.insertar(nuevo);
    } else {
      final actualizado = Estudiante(
        id: editando.id,
        codigo: editando.codigo,
        nombresApellidos: nombre,
        edad: edad,
        carrera: prof,
        celular: tel,
      );
      await _repo.actualizar(actualizado);
    }
    return null;
  }

  Future<void> eliminarEstudiante(int id) async {
    await _repo.eliminar(id);
  }
}