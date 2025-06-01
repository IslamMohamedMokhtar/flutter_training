import 'package:flutter/material.dart';

class CustomTextView extends StatefulWidget {
  final String placeHolder;
  final Color borderColor;
  final double borderThickness;
  final double borderRadius;
  final Color textColor;
  final Color hintColor;
  final int? maxLines;
  final double textSize;
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final EdgeInsetsGeometry contentPadding;

  const CustomTextView({
    super.key,
    required this.placeHolder,
    required this.controller,
    this.borderColor = Colors.grey,
    this.borderThickness = 1.0,
    this.borderRadius = 6.0,
    this.textColor = Colors.black,
    this.hintColor = Colors.grey,
    this.maxLines,
    this.onChanged,
    this.contentPadding = const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    this.textSize = 16
  });

  @override
  State<CustomTextView> createState() => _CustomTextViewState();
}

class _CustomTextViewState extends State<CustomTextView> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      maxLines: widget.maxLines ?? 1,
      minLines: 1,
      onChanged: widget.onChanged,
      textAlignVertical: TextAlignVertical.center,
      style: TextStyle(color: widget.textColor, fontSize: widget.textSize),
      decoration: InputDecoration(
        hintText: widget.placeHolder,
        hintStyle: TextStyle(color: widget.hintColor, fontSize: widget.textSize),
        isDense: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(color: widget.borderColor, width: widget.borderThickness),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(color: widget.borderColor, width: widget.borderThickness),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(color: widget.borderColor, width: widget.borderThickness),
        ),
        contentPadding: widget.contentPadding,
      ),
    );
  }
}
