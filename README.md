<<<<<<< HEAD
# flutter_app_1

A new Flutter project.
=======
# appmovil_01
>>>>>>> 189a3c02f7b263a2251bb544be019e632916331f


import 'screen/screen_datos_personales.dart';



void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'STIVEN PINEDA',
      home: ScreenDatosPersonales(),
    );
  }
}


//flutter run -d chrome
