import 'package:flutter/material.dart';
//import 'package:flutter_app_1/screen/screen_basico1.dart';
//import 'package:flutter_app_1/screen/screen_basico2.dart';
//import 'package:flutter_app_1/screen/screen_calculadora.dart';
//import 'screen/screen_calculadora_de_promedio.dart';
//import 'screen/screen_calculadora_pago.dart';
//import 'screen/screen_calculadora_descuento.dart';
// import 'screen/screen_calculadora_combustible.dart';
//import 'screen/screen_formulario_nombres.dart';
//import 'screen/screen_formulario_correo.dart';
//import 'screen/screen_registro_edad.dart';
//import 'screen/screen_registro_dni.dart';
//import 'screen/screen_registro_password.dart';
// import 'screen/screen_formulario_estudiante.dart';git remote set-url origin https://github.com/StivenPineda24/appmovil_01.git
//import 'controllers/datos_personales_controller.dart';
//import 'screen/screen_datos_personales.dart';
import 'package:flutter/material.dart';

class Estudiante {
  final int id;
  final String codigo;
  final String nombresApellidos;
  final int edad;
  final String carrera;
  final String celular;

  Estudiante({
    required this.id,
    required this.codigo,
    required this.nombresApellidos,
    required this.edad,
    required this.carrera,
    required this.celular,
  });

  Estudiante copyWith({
    String? nombresApellidos,
    int? edad,
    String? carrera,
    String? celular,
  }) {
    return Estudiante(
      id: id,
      codigo: codigo,
      nombresApellidos: nombresApellidos ?? this.nombresApellidos,
      edad: edad ?? this.edad,
      carrera: carrera ?? this.carrera,
      celular: celular ?? this.celular,
    );
  }
}

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Estudiantes - Chrome',
    home: EstudiantesChromeScreen(),
  ));
}

class EstudiantesChromeScreen extends StatefulWidget {
  const EstudiantesChromeScreen({super.key});

  @override
  State<EstudiantesChromeScreen> createState() => _EstudiantesChromeScreenState();
}

class _EstudiantesChromeScreenState extends State<EstudiantesChromeScreen> {
  final List<Estudiante> _estudiantes = [];
  final TextEditingController _buscarCtrl = TextEditingController();
  int _contador = 1;

  List<Estudiante> get _filtrados {
    final q = _buscarCtrl.text.trim().toLowerCase();
    final lista = q.isEmpty
        ? List<Estudiante>.from(_estudiantes)
        : _estudiantes.where((e) {
            return e.codigo.toLowerCase().contains(q) ||
                e.nombresApellidos.toLowerCase().contains(q);
          }).toList();

    lista.sort((a, b) =>
        a.nombresApellidos.toLowerCase().compareTo(b.nombresApellidos.toLowerCase()));
    return lista;
  }

  String _generarCodigo() {
    final cod = 'EST-${_contador.toString().padLeft(4, '0')}';
    _contador++;
    return cod;
  }

  Future<void> _abrirFormulario({Estudiante? existente}) async {
    final nombreCtrl = TextEditingController(text: existente?.nombresApellidos ?? '');
    final edadCtrl = TextEditingController(text: existente?.edad.toString() ?? '');
    final carreraCtrl = TextEditingController(text: existente?.carrera ?? '');
    final celularCtrl = TextEditingController(text: existente?.celular ?? '');

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(existente == null ? 'Registrar Estudiante' : 'Actualizar Estudiante'),
        content: SizedBox(
          width: 360,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (existente != null)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        'Código: ${existente.codigo}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                TextField(
                  controller: nombreCtrl,
                  decoration: const InputDecoration(labelText: 'Nombres y apellidos'),
                ),
                TextField(
                  controller: edadCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Edad'),
                ),
                TextField(
                  controller: carreraCtrl,
                  decoration: const InputDecoration(labelText: 'Carrera profesional'),
                ),
                TextField(
                  controller: celularCtrl,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(labelText: 'Número de celular'),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              final nombre = nombreCtrl.text.trim();
              final carrera = carreraCtrl.text.trim();
              final celular = celularCtrl.text.trim();
              final edad = int.tryParse(edadCtrl.text.trim());

              if (nombre.isEmpty || carrera.isEmpty || celular.isEmpty || edad == null || edad <= 0) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Completa todos los campos con una edad válida.')),
                );
                return;
              }

              setState(() {
                if (existente == null) {
                  _estudiantes.add(
                    Estudiante(
                      id: DateTime.now().microsecondsSinceEpoch,
                      codigo: _generarCodigo(),
                      nombresApellidos: nombre,
                      edad: edad,
                      carrera: carrera,
                      celular: celular,
                    ),
                  );
                } else {
                  final idx = _estudiantes.indexWhere((e) => e.id == existente.id);
                  if (idx != -1) {
                    _estudiantes[idx] = existente.copyWith(
                      nombresApellidos: nombre,
                      edad: edad,
                      carrera: carrera,
                      celular: celular,
                    );
                  }
                }
              });

              Navigator.pop(ctx);
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmarEliminar(Estudiante est) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirmar eliminación'),
        content: Text('¿Eliminar a ${est.nombresApellidos} (${est.codigo})?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('No'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (ok == true) {
      setState(() {
        _estudiantes.removeWhere((e) => e.id == est.id);
      });
    }
  }

  @override
  void dispose() {
    _buscarCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = _filtrados;

    return Scaffold(
      appBar: AppBar(title: const Text('Estudiantes (Google Chrome)')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _abrirFormulario(),
        child: const Icon(Icons.add),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  controller: _buscarCtrl,
                  onChanged: (_) => setState(() {}),
                  decoration: const InputDecoration(
                    hintText: 'Buscar por nombre o código...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              Expanded(
                child: items.isEmpty
                    ? const Center(child: Text('No hay estudiantes registrados'))
                    : ListView.builder(
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final est = items[index];
                          return ListTile(
                            title: Text('${est.codigo} - ${est.nombresApellidos}'),
                            subtitle: Text(
                              '${est.carrera} | Edad: ${est.edad} | Cel: ${est.celular}',
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit),
                                  onPressed: () => _abrirFormulario(existente: est),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete),
                                  onPressed: () => _confirmarEliminar(est),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}