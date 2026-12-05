class Estudiante {
  final int? id;
  final String codigo;
  final String nombresApellidos;
  final int edad;
  final String carrera;
  final String celular;

  Estudiante({
    this.id,
    required this.codigo,
    required this.nombresApellidos,
    required this.edad,
    required this.carrera,
    required this.celular,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'codigo': codigo,
      'nombres_apellidos': nombresApellidos,
      'edad': edad,
      'carrera': carrera,
      'celular': celular,
    };
  }

  factory Estudiante.fromMap(Map<String, dynamic> map) {
    return Estudiante(
      id: map['id'] as int?,
      codigo: map['codigo'] as String,
      nombresApellidos: map['nombres_apellidos'] as String,
      edad: map['edad'] as int,
      carrera: map['carrera'] as String,
      celular: map['celular'] as String,
    );
  }
}