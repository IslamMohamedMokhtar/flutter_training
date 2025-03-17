import 'package:flutter/material.dart';

class Dropdown extends StatefulWidget {
  final List<String> items;
  const Dropdown({super.key, required this.items});

  @override
  _CustomDropdownState createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<Dropdown> {
  String? selectedItem;

  @override
  Widget build(BuildContext context) {
    return DropdownButton<String>(
      value: selectedItem,
      hint: Text("Select an option"),
      isExpanded: true,
      items: widget.items.map((String item) {
        return DropdownMenuItem<String>(
          value: item,
          child: Text(item),
        );
      }).toList(),
      onChanged: (String? newValue) {
        setState(() {
          selectedItem = newValue;
        });
      },
    );
  }
}
