import 'package:flutter/material.dart';
import '../controllers/estudiante_controller.dart';
import '../models/estudiante.dart';

class ScreenEstudiante extends StatefulWidget {
  const ScreenEstudiante({super.key});

  @override
  State<ScreenEstudiante> createState() => _ScreenEstudianteState();
}

class _ScreenEstudianteState extends State<ScreenEstudiante> {
  final EstudianteController _controller = EstudianteController();
  final TextEditingController _buscarCtrl = TextEditingController();

  List<Estudiante> _estudiantes = [];
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _refrescarLista();
  }

  Future<void> _refrescarLista() async {
    setState(() => _cargando = true);
    final lista = await _controller.cargarEstudiantes(filtro: _buscarCtrl.text);
    if (!mounted) return;
    setState(() {
      _estudiantes = lista;
      _cargando = false;
    });
  }

  Future<void> _abrirFormulario({Estudiante? estudiante}) async {
    final nombreCtrl = TextEditingController(text: estudiante?.nombresApellidos ?? '');
    final edadCtrl = TextEditingController(text: estudiante?.edad.toString() ?? '');
    final carreraCtrl = TextEditingController(text: estudiante?.carrera ?? '');
    final celularCtrl = TextEditingController(text: estudiante?.celular ?? '');

    final guardado = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(estudiante == null ? 'Registrar Estudiante' : 'Actualizar Estudiante'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (estudiante != null)
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Código: ${estudiante.codigo}', style: const TextStyle(fontWeight: FontWeight.bold)),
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
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () async {
              final error = await _controller.guardarEstudiante(
                editando: estudiante,
                nombresApellidos: nombreCtrl.text,
                edadTexto: edadCtrl.text,
                carrera: carreraCtrl.text,
                celular: celularCtrl.text,
              );
              if (!ctx.mounted) return;
              if (error != null) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
              } else {
                Navigator.pop(ctx, true);
              }
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );

    if (guardado == true) {
      await _refrescarLista();
    }
  }

  Future<void> _confirmarEliminar(Estudiante est) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirmar eliminación'),
        content: Text('¿Deseas eliminar a ${est.nombresApellidos} (${est.codigo})?'),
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

    if (confirmar == true && est.id != null) {
      await _controller.eliminarEstudiante(est.id!);
      await _refrescarLista();
    }
  }

  @override
  void dispose() {
    _buscarCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gestión de Estudiantes')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _abrirFormulario(),
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: _buscarCtrl,
              onChanged: (_) => _refrescarLista(),
              decoration: const InputDecoration(
                hintText: 'Buscar por nombre o código...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: _cargando
                ? const Center(child: CircularProgressIndicator())
                : _estudiantes.isEmpty
                    ? const Center(child: Text('No hay estudiantes registrados'))
                    : ListView.builder(
                        itemCount: _estudiantes.length,
                        itemBuilder: (context, index) {
                          final est = _estudiantes[index];
                          return ListTile(
                            title: Text('${est.codigo} - ${est.nombresApellidos}'),
                            subtitle: Text('${est.carrera} | Edad: ${est.edad} | Cel: ${est.celular}'),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit),
                                  onPressed: () => _abrirFormulario(estudiante: est),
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
          ),Z 
        ],
      ),
    );
  }
}