import 'package:flutter/material.dart';
import 'home_page.dart';
import 'diagnostico_page.dart';
import 'diario_suenos_page.dart';
import 'meditacion.dart';

class PantallaMain extends StatefulWidget {
  const PantallaMain({super.key});

  @override
  State<PantallaMain> createState() => _PantallaMainState();
}

class _PantallaMainState extends State<PantallaMain> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const DiagnosticoSueno(),
    const DiarioSuenos(),
    const Meditacion(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF1A0A3D),
        selectedItemColor: const Color(0xFFBD96FF),
        unselectedItemColor: Colors.white70, 
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.medical_information),
            label: "Diagnóstico",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book),
            label: "Diario Sueños",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.self_improvement),
            label: "Meditación",
          ),
        ],
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
