import 'package:flutter/material.dart';

class Dropdown extends StatefulWidget {
  final List<String> items;
  final String? hint;
  final Color borderColor;
  final Color enabledBorderColor;
  final Color focusedBorderColor;
  final double borderRadius;
  final double borderThickness;
  final EdgeInsetsGeometry contentPadding;
  final Widget? icon;
  final ValueChanged<String?>? onChanged;
  final String? initialValue;
  final Color textColor;
  final double textSize;

  const Dropdown({
    super.key,
    required this.items,
    this.hint = "Select an option",
    this.borderColor = Colors.grey,
    this.enabledBorderColor = Colors.black26,
    this.focusedBorderColor = Colors.grey,
    this.borderRadius = 6,
    this.borderThickness = 1.0,
    this.contentPadding = const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    this.icon = const Icon(Icons.chevron_right),
    this.onChanged,
    this.initialValue,
    this.textColor = Colors.black,
    this.textSize = 16
  });

  @override
  _CustomDropdownState createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<Dropdown> {
  late String? selectedItem;

  @override
  void initState() {
    super.initState();
    selectedItem = widget.items.contains(widget.initialValue) ? widget.initialValue : null;
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: selectedItem,
      hint: Text(widget.hint ?? '', style: TextStyle(color: widget.textColor, fontSize: widget.textSize)),
      isExpanded: true,
      style: TextStyle(color: widget.textColor, fontSize: widget.textSize),
      items: widget.items.map((String item) {
        return DropdownMenuItem<String>(
          value: item,
          child: Text(item, style: TextStyle(color: widget.textColor, fontSize: widget.textSize))
        );
      }).toList(),
      onChanged: (String? newValue) {
        setState(() => selectedItem = newValue);
        widget.onChanged?.call(newValue);
      },
      icon: widget.icon,
      decoration: InputDecoration(
        isDense: true,
        contentPadding: widget.contentPadding,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(color: widget.borderColor, width: widget.borderThickness),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(color: widget.enabledBorderColor, width: widget.borderThickness),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(color: widget.focusedBorderColor, width: widget.borderThickness),
        ),
      ),
    );
  }
}
