import 'dart:async';
import 'dart:math';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class LiveChart extends StatefulWidget {
  const LiveChart({super.key});

  @override
  State<LiveChart> createState() => _LiveChartState();
}

class _LiveChartState extends State<LiveChart> {
  final List<FlSpot> _data = [];
  late Timer _timer;
  double _xValue = 0;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      setState(() {
        _xValue += 0.1;
        _data.add(FlSpot(_xValue, _generateRandomValue()));
        if (_data.length > 50) {
          _data.removeAt(0);
        }
      });
    });
  }

  double _generateRandomValue() {
    return Random().nextDouble() * 10;
  }

  @override
  Widget build(BuildContext context) {
    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: false),
        titlesData: const FlTitlesData(show: false),
        borderData: FlBorderData(
          show: true,
          border: Border.all(color: const Color(0xff37434d), width: 1),
        ),
        minX: _data.isNotEmpty ? _data.first.x : 0,
        maxX: _data.isNotEmpty ? _data.last.x : 1,
        minY: 0,
        maxY: 12,
        lineBarsData: [
          LineChartBarData(
            spots: _data,
            isCurved: true,
            color: Colors.greenAccent,
            barWidth: 5,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: [
                  Colors.greenAccent.withOpacity(0.3),
                  Colors.greenAccent.withOpacity(0.0),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }
}
