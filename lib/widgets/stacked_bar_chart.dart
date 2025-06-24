import 'package:flutter/material.dart';
import 'package:training_flutter/model/chart_data.dart';

class StorageBarChart extends StatelessWidget {
  final List<ChartData> chartData;

  StorageBarChart({required this.chartData});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Storage",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),

        Container(
          height: 28,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.transparent,
          ),
          child: Row(
            children: chartData.map((data) {
              int index = chartData.indexOf(data);
              return _buildBarSegment(data, index, chartData.length);
            }).toList(),
          ),
        ),

        SizedBox(height: 10),
        LayoutBuilder(
          builder: (context, constraints) {
            double spacing = 8;
            double minItemWidth = 100;
            double maxWidth = constraints.maxWidth;

            int itemsPerRow = (maxWidth + spacing) ~/ (minItemWidth + spacing);
            double totalSpacing = spacing * (itemsPerRow - 1);
            double itemWidth = (maxWidth - totalSpacing) / itemsPerRow;

            return Align(
              alignment: Alignment.center,
              child: Wrap(
                spacing: spacing,
                runSpacing: spacing,
                alignment: WrapAlignment.center,
                children: chartData.map((data) {
                  return SizedBox(
                    width: itemWidth,
                    child: AspectRatio(
                      aspectRatio: 4,
                      child: _buildLegend(data.color, data.title),
                    ),
                  );
                }).toList(),
              ),
            );
          },
        )
      ],
    );
  }

  Widget _buildBarSegment(ChartData data, int index, int length) {
    return Expanded(
      flex: data.width,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 2),
        child: Container(
          decoration: BoxDecoration(
            color: data.color,
            borderRadius: BorderRadius.horizontal(
              left: index == 0 ? Radius.circular(5) : Radius.zero,
              right: index == length - 1 ? Radius.circular(5) : Radius.zero,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLegend(Color color, String label) {
    return Row(
      children: [
        Container(width: 10, height: 10, color: color),
        SizedBox(width: 4),
        Text(label, style: TextStyle(fontSize: 16)),
      ],
    );
  }
}
