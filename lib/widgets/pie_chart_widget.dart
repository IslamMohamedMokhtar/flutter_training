import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:training_flutter/model/chart_data.dart';

class PieChartWidget extends StatelessWidget {
  final List<ChartData> chartData;
  const PieChartWidget({super.key, required this.chartData});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double size = constraints.maxWidth * 0.6;
        return Center(
          child: Container(
            padding: const EdgeInsets.all(50.0), // Adjust padding
            child: SizedBox(
              width: size,
              height: size,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  PieChart(
                    PieChartData(
                      sections: chartData.map((data) {
                        return _buildSection(data.color, data.width.toDouble(), size * 0.25);
                      }).toList(),
                      sectionsSpace: 2,
                      centerSpaceRadius: size * 0.35,
                    ),
                  ),
                  Text(
                    "Total\n100%",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  PieChartSectionData _buildSection(Color color, double value, double radius) {
    return PieChartSectionData(
      color: color,
      value: value,
      title: '$value%',
      radius: radius,
    );
  }
}
