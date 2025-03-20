import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BottomSheetCell extends StatelessWidget{
  final String title;
  final IconData iconData;
  final VoidCallback callback;
  const BottomSheetCell({super.key, required this.title, required this.iconData, required this.callback});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent, // Ensures it blends with the background
      child: InkWell(
        onTap: callback,
        borderRadius: BorderRadius.circular(8), // Optional: Adds rounded effect
        child: Padding(
          padding: EdgeInsets.all(16), // Bottom padding
          child: Row(
            children: [
              Expanded(child: Text(title)),
              Icon(iconData),
            ],
          ),
        ),
      ),
    );
  }


}