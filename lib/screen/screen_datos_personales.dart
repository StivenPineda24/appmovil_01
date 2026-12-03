import 'package:flutter/material.dart';
import '../controllers/datos_personales_controller.dart';

class ScreenDatosPersonales extends StatefulWidget {
  final Function(bool) onToggleTheme;
  final bool isDarkMode;

  const ScreenDatosPersonales({
    super.key,
    required this.onToggleTheme,
    required this.isDarkMode,
  });

  @override
  State<ScreenDatosPersonales> createState() => _ScreenDatosPersonalesState();
}

class _ScreenDatosPersonalesState extends State<ScreenDatosPersonales> {
  final _controller = DatosPersonalesController();

  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _edadController = TextEditingController();

  final List<String> _carreras = [
    'Desarrollo de Sistemas de Información',
    'Enfermería Técnica',
    'Producción Agropecuaria',
    'Construcción Civil',
    'Contabilidad',
  ];

  String? _carreraSeleccionada;
  bool _modoOscuro = false;

  @override
  void initState() {
    super.initState();
    _modoOscuro = widget.isDarkMode;
    _cargarInformacionGuardada();
  }

  Future<void> _cargarInformacionGuardada() async {
    final datos = await _controller.cargarDatos();
    setState(() {
      _nombreController.text = datos['nombre'] ?? '';
      _edadController.text = datos['edad'] ?? '';
      if (datos['carrera'] != null && _carreras.contains(datos['carrera'])) {
        _carreraSeleccionada = datos['carrera'];
      }
    });
  }

  Future<void> _guardar() async {
    if (_nombreController.text.isEmpty ||
        _edadController.text.isEmpty ||
        _carreraSeleccionada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor completa todos los campos.')),
      );
      return;
    }

    await _controller.guardarDatos(
      nombre: _nombreController.text.trim(),
      edad: _edadController.text.trim(),
      carrera: _carreraSeleccionada!,
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Datos guardados correctamente.')),
      );
    }
  }

  Future<void> _eliminar() async {
    await _controller.eliminarDatos();
    setState(() {
      _nombreController.clear();
      _edadController.clear();
      _carreraSeleccionada = null;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Datos eliminados de la memoria.')),
      );
    }
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _edadController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de Datos Personales'),
        actions: [
          Row(
            children: [
              const Icon(Icons.dark_mode),
              Switch(
                value: _modoOscuro,
                onChanged: (val) {
                  setState(() {
                    _modoOscuro = val;
                  });
                  _controller.guardarModoOscuro(val);
                  widget.onToggleTheme(val);
                },
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _nombreController,
              decoration: const InputDecoration(
                labelText: 'Nombre del estudiante',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _edadController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Edad',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.numbers),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _carreraSeleccionada,
              hint: const Text('Selecciona una carrera'),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.school),
              ),
              items: _carreras.map((String carrera) {
                return DropdownMenuItem<String>(
                  value: carrera,
                  child: Text(carrera),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  _carreraSeleccionada = newValue;
                });
              },
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _guardar,
                    icon: const Icon(Icons.save),
                    label: const Text('Guardar'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _eliminar,
                    icon: const Icon(Icons.delete),
                    label: const Text('Eliminar'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}