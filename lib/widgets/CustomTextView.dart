import 'package:flutter/material.dart';

class CustomTextView extends StatefulWidget {
  final String placeHolder;
  final String? errorMessage;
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
  final bool isObscuredText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final VoidCallback? suffixIconOnPressed;
  final VoidCallback? onFocusLost;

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
    this.contentPadding = const EdgeInsets.symmetric(
      horizontal: 16,
      vertical: 16,
    ),
    this.textSize = 16,
    this.isObscuredText = false,
    this.suffixIcon,
    this.prefixIcon,
    this.suffixIconOnPressed,
    this.onFocusLost,
    this.errorMessage,
  });

  @override
  State<CustomTextView> createState() => _CustomTextViewState();
}

class _CustomTextViewState extends State<CustomTextView> {
  final _focusNode = FocusNode();
  @override
  void initState() {
    super.initState();
    print('aga');
    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        widget.onFocusLost?.call();
      }
    });
  }
  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      maxLines: widget.isObscuredText ? 1 : widget.maxLines ?? 1,
      minLines: 1,
      focusNode: _focusNode,
      onChanged: widget.onChanged,
      obscureText: widget.isObscuredText,
      textAlignVertical: TextAlignVertical.center,
      style: TextStyle(color: widget.textColor, fontSize: widget.textSize),
      decoration: InputDecoration(
        errorText: widget.errorMessage,
        prefixIcon: widget.prefixIcon,
        suffixIcon: _buildSuffixIcon(),
        hintText: widget.placeHolder,
        hintStyle: TextStyle(
          color: widget.hintColor,
          fontSize: widget.textSize,
        ),
        isDense: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(
            color: widget.borderColor,
            width: widget.borderThickness,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(
            color: widget.borderColor,
            width: widget.borderThickness,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(
            color: widget.borderColor,
            width: widget.borderThickness,
          ),
        ),
        contentPadding: widget.contentPadding,
      ),
    );
  }
  Widget? _buildSuffixIcon() {

    if (widget.suffixIcon != null) {
      return IconButton(
        icon: widget.suffixIcon!,
        onPressed: widget.suffixIconOnPressed,
      );
    }

    return widget.suffixIcon;
  }
}
