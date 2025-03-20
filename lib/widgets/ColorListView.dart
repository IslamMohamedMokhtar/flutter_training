import 'package:flutter/material.dart';
import 'package:training_flutter/widgets/ColorCell.dart';

class ColorListview extends StatefulWidget {
  final List<String> colorList;
  final String? initialColor;
  final ValueChanged<String>? onColorSelected;

  const ColorListview({
    super.key,
    this.colorList = const [
      "#FF6900",
      "#FCB900",
      "#7BDCB5",
      "#00D084",
      "#8ED1FC",
      "#0693E3",
      "#ABB8C3",
      "#EB144C",
      "#F78DA7",
      "#9900EF",
      "#111B73",
    ],
    this.initialColor,
    this.onColorSelected,
  });

  @override
  State<ColorListview> createState() => _ColorListviewState();
}

class _ColorListviewState extends State<ColorListview> {
  String? selectedColor;
  final TextEditingController _textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Set initial selected color from input or default to first color in the list
    selectedColor = widget.initialColor != null &&
        widget.colorList.contains(widget.initialColor)
        ? widget.initialColor
        : (widget.colorList.isNotEmpty ? widget.colorList.first : null);

    if (selectedColor != null) {
      _textController.text = selectedColor!.substring(1); // Remove `#`
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const double cellSize = 40;

    return Align(
      alignment: Alignment.topCenter,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ...widget.colorList.map((colorHex) {
              final isSelected = selectedColor == colorHex;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    widget.onColorSelected?.call(colorHex);
                    selectedColor = colorHex;
                    _textController.text = colorHex.substring(1); // Remove `#`
                  });
                },
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    ColorCell(color: colorHex, cellSize: cellSize),
                    if (isSelected)
                      const Icon(Icons.check, color: Colors.white, size: 24),
                  ],
                ),
              );
            }).toList(),

            // Input Field as a Grid Cell (Spanning 2 columns)
            SizedBox(
              width: (cellSize * 3) + (5 * 3),
              // Ensuring it spans 2 grid cells + spacing
              height: cellSize,
              child: Row(
                children: [
                  // Left Gray Box with "#"
                  Container(
                    width: cellSize / 2,
                    height: cellSize,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(8),
                        bottomLeft: Radius.circular(8),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      "#",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  // Text Field taking remaining space
                  Flexible(child: buildColorTextView(cellSize)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildColorTextView(double cellSize) {
    return Container(
      height: cellSize,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(8),
          bottomRight: Radius.circular(8),
        ),
      ),
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: TextField(
        controller: _textController,
        maxLines: 1,
        textAlign: TextAlign.left,
        style: const TextStyle(fontSize: 16, overflow: TextOverflow.ellipsis),
        decoration: const InputDecoration(
          border: InputBorder.none,
          isDense: true,
          contentPadding: EdgeInsets.zero,
        ),
      ),
    );
  }
}
