import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DiarioSuenos extends StatefulWidget {
  const DiarioSuenos({super.key});

  @override
  State<DiarioSuenos> createState() => _DiarioSuenosState();
}

class _DiarioSuenosState extends State<DiarioSuenos> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  List<String> _dreams = [];

  // Colores personalizados
  final Color backgroundColor = const Color(0xFF1A0A3D);
  final Color cardColor = const Color(0xFF2D1B5A);
  final Color textColor = Colors.white;
  
  // 🔹 Color del título del AppBar (personalizado)
  final Color appBarTitleColor = const Color(0xFFC5B0FF);

  final Color accentColor = Colors.deepPurpleAccent;

  @override
  void initState() {
    super.initState();
    _loadDreams();
  }

  Future<void> _loadDreams() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _dreams = prefs.getStringList('dream_list') ?? [];
    });
  }

  Future<void> _saveDream() async {
    final title = _titleController.text.trim();
    final desc = _descController.text.trim();

    if (title.isEmpty || desc.isEmpty) return;

    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    final formattedDate =
        "${now.day}/${now.month}/${now.year} ${now.hour}:${now.minute.toString().padLeft(2, '0')}";

    final newDream = "$formattedDate | $title - $desc";

    setState(() {
      _dreams.insert(0, newDream);
    });

    await prefs.setStringList('dream_list', _dreams);
    _titleController.clear();
    _descController.clear();
  }

  Future<void> _deleteDream(int index) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _dreams.removeAt(index);
    });
    await prefs.setStringList('dream_list', _dreams);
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
          'Diario de Sueño',
          style: TextStyle(
            color: appBarTitleColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: IconThemeData(color: textColor),
      ),
      body: Container(
        color: backgroundColor,
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Campo título
            TextField(
              controller: _titleController,
              maxLines: 1,
              style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
              decoration: InputDecoration(
                hintText: 'Título del sueño',
                hintStyle: TextStyle(color: Colors.white70),
                filled: true,
                fillColor: cardColor,
                border: InputBorder.none,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              ),
            ),
            const SizedBox(height: 8),

            
            TextField(
              controller: _descController,
              maxLines: 5,
              style: TextStyle(color: textColor),
              decoration: InputDecoration(
                hintText: 'Describe tu sueño...',
                hintStyle: TextStyle(color: Colors.white70),
                filled: true,
                fillColor: cardColor,
                border: InputBorder.none,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              ),
            ),
            const SizedBox(height: 8),

            
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: accentColor,
                foregroundColor: textColor,
              ),
              onPressed: _saveDream,
              child: const Text('Guardar'),
            ),
            const SizedBox(height: 16),

            Expanded(
              child: _dreams.isEmpty
                  ? Center(
                      child: Text(
                        'No hay sueños guardados',
                        style: TextStyle(color: textColor, fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                    )
                  : ListView.separated(
                      itemCount: _dreams.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        return Card(
                          color: cardColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            title: Text(
                              _dreams[index],
                              style:
                                  TextStyle(color: textColor, fontSize: 14),
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete,
                                  color: Color.fromARGB(255, 187, 183, 255)),
                              onPressed: () => _deleteDream(index),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
