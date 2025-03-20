import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ColorCell extends StatelessWidget {
  final String color;
  final double cellSize;
  const ColorCell({super.key, required this.color, required this.cellSize});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: cellSize,
      height: cellSize,
      decoration: BoxDecoration(
        color: _hexToColor(color),
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }

  // Helper function to convert hex string to Color
  Color _hexToColor(String hex) {
    hex = hex.replaceAll("#", ""); // Remove # if present
    if (hex.length == 6) {
      hex = "FF$hex"; // Add alpha channel if missing
    }
    return Color(int.parse(hex, radix: 16));
  }
}
