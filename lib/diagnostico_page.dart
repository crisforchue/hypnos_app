import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class DiagnosticoSueno extends StatefulWidget {
  const DiagnosticoSueno({super.key});

  @override
  State<DiagnosticoSueno> createState() => _DiagnosticoSuenoState();
}

final Color backgroundColor = const Color(0xFF1A0A3D);
final Color textColor = const Color(0xFFC5B0FF);
final Color toggleSelectedColor = Color(0xFFBD96FF);
final Color toggleUnselectedColor = Colors.white70;

final List<Color> barColors = [
  Colors.purpleAccent,
  Colors.deepPurple,
  Colors.deepPurpleAccent,
  Colors.indigo,
  Colors.purple,
  Colors.deepPurple.shade200,
  Colors.purple.shade300,
];

final Color bedTimeCardColor = const Color(0xFFBC98FF);
final Color wakeTimeCardColor = const Color(0xFFBC98FF);

final Color bedTimeTitleColor = const Color(0xFFF1D2FF);
final Color bedTimeHourColor = const Color(0xFFF1D2FF);

final Color wakeTimeTitleColor = const Color(0xFFF1D2FF);
final Color wakeTimeHourColor = const Color(0xFFF1D2FF);

class _DiagnosticoSuenoState extends State<DiagnosticoSueno> {
  TimeOfDay _bedTime = const TimeOfDay(hour: 22, minute: 0);
  TimeOfDay _wakeTime = const TimeOfDay(hour: 4, minute: 0);

  List<bool> isSelected = [true, false];

  Future<void> _pickTime(bool isBedTime) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: isBedTime ? _bedTime : _wakeTime,
      initialEntryMode: TimePickerEntryMode.dial,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.dark(
              primary: toggleSelectedColor,
              onPrimary: Colors.black,
              surface: backgroundColor,
              onSurface: textColor,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: toggleSelectedColor,
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        isBedTime ? _bedTime = picked : _wakeTime = picked;
      });
    }
  }

  Widget _timeCard(
    String label,
    TimeOfDay time,
    bool isBedTime,
    Color cardColor,
    Color titleColor,
    Color hourColor,
  ) {
    return InkWell(
      onTap: () => _pickTime(isBedTime),
      child: Card(
        color: cardColor,
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(width: 2, color: Colors.transparent),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 24),
          child: Column(
            children: [
              Text(label, style: TextStyle(fontSize: 16, color: titleColor)),
              const SizedBox(height: 8),
              Text(
                time.format(context),
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: hourColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        title: Align(
          alignment: Alignment.center,
          child: Text(
            "Diagnóstico de sueño semanal",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: textColor,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _timeCard(
                  "Hora de dormir",
                  _bedTime,
                  true,
                  bedTimeCardColor,
                  bedTimeTitleColor,
                  bedTimeHourColor,
                ),
                _timeCard(
                  "Hora de despertar",
                  _wakeTime,
                  false,
                  wakeTimeCardColor,
                  wakeTimeTitleColor,
                  wakeTimeHourColor,
                ),
              ],
            ),
            const SizedBox(height: 20),
            ToggleButtons(
              isSelected: isSelected,
              onPressed: (index) {
                setState(() {
                  for (int i = 0; i < isSelected.length; i++) {
                    isSelected[i] = i == index;
                  }
                });
              },
              selectedColor: toggleSelectedColor,
              fillColor: toggleSelectedColor.withOpacity(0.2),
              color: toggleUnselectedColor,
              borderColor: toggleSelectedColor,
              selectedBorderColor: toggleSelectedColor,
              borderRadius: BorderRadius.circular(8),
              children: const [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text("Día"),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text("Semana"),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              "Semanal",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
            Text(
              "Dormiste esto durante la semana...",
              style: TextStyle(color: textColor),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 12,
                  barTouchData: BarTouchData(enabled: false),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: 1,
                    getDrawingHorizontalLine: (value) {
                      return FlLine(
                        color: const Color.fromARGB(31, 255, 255, 255),
                        strokeWidth: 1,
                      );
                    },
                  ),
                  titlesData: FlTitlesData(
                    show: true,
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        interval: 1,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            value.toInt().toString(),
                            style: TextStyle(color: textColor),
                          );
                        },
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 32,
                        getTitlesWidget: (value, meta) {
                          const days = [
                            'Dom', 'Lun', 'Mar', 'Mie', 'Jue', 'Vie', 'Sáb'
                          ];
                          return Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text(
                              days[value.toInt() % 7],
                              style: TextStyle(color: textColor),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  barGroups: List.generate(7, (index) {
                    return BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          toY: (index + 4).toDouble(),
                          width: 18,
                          color: barColors[index],
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
