import 'package:shared_preferences/shared_preferences.dart';

class DatosPersonalesController {
  static const String _keyNombre = 'estudiante_nombre';
  static const String _keyEdad = 'estudiante_edad';
  static const String _keyCarrera = 'estudiante_carrera';
  static const String _keyModoOscuro = 'modo_oscuro';

  guardarDatos({
    required String nombre,
    required String edad,
    required String carrera,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyNombre, nombre);
    await prefs.setString(_keyEdad, edad);
    await prefs.setString(_keyCarrera, carrera);
    return true;
  }

  cargarDatos() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'nombre': prefs.getString(_keyNombre),
      'edad': prefs.getString(_keyEdad),
      'carrera': prefs.getString(_keyCarrera),
    };
  }

  eliminarDatos() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyNombre);
    await prefs.remove(_keyEdad);
    await prefs.remove(_keyCarrera);
  }

  guardarModoOscuro(bool esModoOscuro) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyModoOscuro, esModoOscuro);
  }

  cargarModoOscuro() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyModoOscuro) ?? false;
  }
}