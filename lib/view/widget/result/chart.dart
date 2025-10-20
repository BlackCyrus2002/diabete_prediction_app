import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class Chart extends StatefulWidget {
  const Chart({super.key, required this.prediction});
  final Map<String, dynamic> prediction;

  @override
  State<Chart> createState() => _ChartState();
}

class _ChartState extends State<Chart> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      padding: const EdgeInsets.all(8.0),
      child: PieChart(
        PieChartData(
          sectionsSpace: 2, // espace entre les parts
          centerSpaceRadius: 40, // trou au centre
          sections: _buildSections(),
        ),
      ),
    );
  }

  List<PieChartSectionData> _buildSections() {
    return [
      PieChartSectionData(
        color: Colors.redAccent,
        value: widget.prediction["probabilities"]["no_diabetes"],
        title: '${widget.prediction["probabilities"]["no_diabetes"]}%',
        radius: 60,
        titleStyle: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      PieChartSectionData(
        color: Colors.greenAccent[400],
        value: widget.prediction["probabilities"]["diabetes"],
        title: '${widget.prediction["probabilities"]["diabetes"]}%',
        radius: 55,
        titleStyle: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    ];
  }
}
