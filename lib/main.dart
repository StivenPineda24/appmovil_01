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
import 'package:flutter/material.dart';
import 'controllers/datos_personales_controller.dart';
import 'screen/screen_datos_personales.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final controller = DatosPersonalesController();
  final isDarkMode = await controller.cargarModoOscuro();

  runApp(MyApp(initialDarkMode: isDarkMode));
}

class MyApp extends StatefulWidget {
  final bool initialDarkMode;
  const MyApp({super.key, required this.initialDarkMode});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late bool _isDarkMode;

  @override
  void initState() {
    super.initState();
    _isDarkMode = widget.initialDarkMode;
  }

  void _toggleTheme(bool isDark) {
    setState(() {
      _isDarkMode = isDark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Persistencia con SharedPreferences',
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorSchemeSeed: Colors.blue,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.blue,
      ),
      home: ScreenDatosPersonales(
        isDarkMode: _isDarkMode,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}