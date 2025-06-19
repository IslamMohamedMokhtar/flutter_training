import 'package:flutter/cupertino.dart';

class SlidableViewData{
  final VoidCallback onAction;
  final String title;
  final Color color;
  final IconData iconData;

  SlidableViewData({required this.onAction, required this.title, required this.color, required this.iconData});
}