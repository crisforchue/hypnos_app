import 'dart:async';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class Meditacion extends StatefulWidget {
  const Meditacion({super.key});

  @override
  State<Meditacion> createState() => _MeditacionState();
}

class _MeditacionState extends State<Meditacion> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  Timer? _stopTimer;

  int _minutes = 5; 
  bool _isPlaying = false;

  
  final Color backgroundColor = const Color(0xFF1A0A3D);
  final Color cardColor = const Color(0xFF2D1B5A);
  final Color textColor = Colors.white;
  final Color accentColor = Colors.deepPurpleAccent;
  final Color appBarTitleColor = const Color(0xFFC5B0FF);

  Future<void> _startMeditacion() async {
    try {
      await _audioPlayer.play(AssetSource('sounds/meditacion.mp3'));
    } catch (e) {}
    setState(() {
      _isPlaying = true;
    });
    _stopTimer?.cancel();
    _stopTimer = Timer(Duration(minutes: _minutes), () {
      _stopMeditacion();
    });
  }

  Future<void> _stopMeditacion() async {
    try {
      await _audioPlayer.stop();
    } catch (e) {}
    _stopTimer?.cancel();
    setState(() {
      _isPlaying = false;
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    _stopTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Meditación',
          style: TextStyle(
            color: appBarTitleColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: IconThemeData(color: textColor),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Icon(
              Icons.access_time,
              color: appBarTitleColor,
              size: 80,
            ),
            const SizedBox(height: 20),

            Text(
              'Temporizador...',
              style: TextStyle(fontSize: 18, color: textColor),
              textAlign: TextAlign.center,
            ),

            Slider(
              activeColor: accentColor,
              inactiveColor: Colors.white24,
              value: _minutes.toDouble(),
              min: 1,
              max: 60,
              divisions: 59,
              label: "$_minutes min",
              onChanged: _isPlaying
                  ? null
                  : (value) {
                      setState(() {
                        _minutes = value.toInt();
                      });
                    },
            ),
            const SizedBox(height: 20),

            
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: _isPlaying ? const Color(0xFF8AB9E0) : Colors.white24,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    _isPlaying ? Icons.play_circle_fill : Icons.timer,
                    color: _isPlaying ? const Color(0xFF8AB9E0) : Colors.white70,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    _isPlaying
                        ? 'Meditación en progreso — $_minutes min'
                        : 'Lista para iniciar ($_minutes min)',
                    style: TextStyle(
                      fontSize: 16,
                      color: textColor,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
            _isPlaying
                ? ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 6, 0, 29),
                      foregroundColor: textColor,
                    ),
                    onPressed: _stopMeditacion,
                    child: const Text('Detener'),
                  )
                : ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accentColor,
                      foregroundColor: textColor,
                    ),
                    onPressed: _startMeditacion,
                    child: const Text('Iniciar'),
                  ),
          ],
        ),
      ),
    );
  }
}
