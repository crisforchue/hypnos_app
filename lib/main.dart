import 'package:flutter/material.dart';
import 'login_page.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized(); // <- para que funcione
  await Hive.initFlutter(); // <- inicia el hive
  await Hive.openBox("userBox"); // <- donde se guardan los datos

  
  runApp(const HypnosApp());
}

class HypnosApp extends StatelessWidget {
  const HypnosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}

