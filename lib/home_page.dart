import 'package:flutter/material.dart';
import 'diagnostico_page.dart';
import 'diario_suenos_page.dart';
import 'meditacion.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  
  final Color backgroundColor = const Color(0xFF1A0A3D);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A0A3D),
        surfaceTintColor: Colors.transparent,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              '',
              style: TextStyle(color: Colors.white),
            ),
            const SizedBox(width: 8),
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.white.withOpacity(0.3),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: const Icon(Icons.cloud, color: Colors.white),
            ),
          ],
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.white.withOpacity(0.3),
                    blurRadius: 30,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: const Icon(
                Icons.access_time,
                size: 75,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),

            
            const Text(
              '¡Bienvenido/a!',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              'Recuerda visitarme a diario...',
              style: TextStyle(
                fontSize: 18,
                color: Colors.white70,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),

            
            _buildNavButton(
              context,
              label: '¡Debes revisar tus horas de descanso!',
              icon: Icons.medical_information,
              page: const DiagnosticoSueno(),
              buttonColor: const Color(0xFFBD96FF),
              textColor: Colors.white,
              iconColor: Colors.white,
            ),
            const SizedBox(height: 55),
            _buildNavButton(
              context,
              label: 'Cuentame de tus sueños...',
              icon: Icons.book,
              page: const DiarioSuenos(),
              buttonColor: const Color(0xFF6850D1),
              textColor: Colors.white,
              iconColor: Colors.white,
            ),
            const SizedBox(height: 55),
            _buildNavButton(
              context,
              label: 'Y realicemos meditaciones juntos.',
              icon: Icons.self_improvement,
              page: const Meditacion(),
              buttonColor: const Color.fromARGB(255, 54, 47, 151),
              textColor: Colors.white,
              iconColor: Colors.white,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavButton(
    BuildContext context, {
    required String label,
    required IconData icon,
    required Widget page,
    required Color buttonColor,
    required Color textColor,
    required Color iconColor,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton.icon(
        icon: Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: iconColor.withOpacity(0.2),
                blurRadius: 8,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Icon(icon, size: 28, color: iconColor),
        ),
        label: Text(
          label,
          style: TextStyle(fontSize: 15, color: textColor),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          padding: const EdgeInsets.symmetric(vertical: 15),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => page),
          );
        },
      ),
    );
  }
}
