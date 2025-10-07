import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'home_screen.dart';
import 'dart:io';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); // asegura inicialización
  print('Current working directory: ${Directory.current.path}');

  // Verifica si el archivo .env existe
  final envFile = File('.env');
  print('.env exists? ${envFile.existsSync()}');

  // Carga .env
  try {
    await dotenv.load(fileName: ".env");
    print('.env loaded successfully!');
  } catch (e) {
    print('Error loading .env: $e');
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
