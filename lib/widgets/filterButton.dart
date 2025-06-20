import 'package:flutter/cupertino.dart';

class FilterButton extends StatelessWidget {
  final String title;
  final IconData icon;
  final double width;
  final Color borderColor;
  final Color textColor;
  final Function() onPressed;
  const FilterButton({
    super.key,
    required this.title,
    required this.icon,
    required this.width,
    this.borderColor = CupertinoColors.inactiveGray,
    this.textColor = CupertinoColors.black,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      margin: const EdgeInsets.all(8), // Add margin here
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 1),
      decoration: BoxDecoration(
        border: Border.all(color: borderColor, width: 1.0),
        borderRadius: BorderRadius.circular(8),
      ),
      child: CupertinoButton(
        onPressed: onPressed,
        borderRadius: BorderRadius.circular(8),
        color: CupertinoColors.transparent,
        padding: EdgeInsets.zero, // Remove redundant padding
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: TextStyle(color: textColor)),
            Icon(icon, color: textColor),
          ],
        ),
      ),
    );
  }
}