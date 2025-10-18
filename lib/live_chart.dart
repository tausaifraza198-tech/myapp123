import 'dart:math';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:myapp/main.dart';

class LiveChart extends StatefulWidget {
  const LiveChart({super.key});

  @override
  State<LiveChart> createState() => _LiveChartState();
}

class _LiveChartState extends State<LiveChart> {
  late List<FlSpot> _spots;

  @override
  void initState() {
    super.initState();
    _spots = _generateInitialData();
  }

  List<FlSpot> _generateInitialData() {
    final random = Random();
    double startValue = 60000;
    return List.generate(100, (index) {
      startValue += random.nextDouble() * 1000 - 500;
      return FlSpot(index.toDouble(), startValue);
    });
  }

  @override
  Widget build(BuildContext context) {
    return LineChart(
      LineChartData(
        gridData: FlGridData(
          show: true,
          drawVerticalLine: true,
          getDrawingHorizontalLine: (value) {
            return FlLine(
              color: royalGold.withOpacity(0.1),
              strokeWidth: 1,
            );
          },
          getDrawingVerticalLine: (value) {
            return FlLine(
              color: sapphireBlue.withOpacity(0.1),
              strokeWidth: 1,
            );
          },
        ),
        titlesData: const FlTitlesData(
          show: false,
        ),
        borderData: FlBorderData(
          show: true,
          border: Border.all(color: royalGold.withOpacity(0.2), width: 1),
        ),
        minX: 0,
        maxX: 99,
        minY: 55000,
        maxY: 65000,
        lineBarsData: [
          LineChartBarData(
            spots: _spots,
            isCurved: true,
            color: royalGold,
            barWidth: 3,
            isStrokeCapRound: true,
            dotData: const FlDotData(
              show: false,
            ),
            belowBarData: BarAreaData(
              show: true,
              color: sapphireBlue.withOpacity(0.3),
            ),
          ),
        ],
      ),
    );
  }
}
