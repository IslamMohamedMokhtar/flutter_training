import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:training_flutter/widgets/shimmer_circle.dart';

class CircularIcon extends StatelessWidget {
  final String? icon;
  final Color backGroundColor;
  final Color borderColor;
  final double borderWidth;
  final bool hasBorder; // Flag to enable or disable the border

  const CircularIcon({
    super.key,
    this.icon,
    this.backGroundColor = CupertinoColors.systemGrey4,
    this.borderColor = Colors.grey,
    this.borderWidth = 2.0,
    this.hasBorder = false, // Default: no border
  });

  @override
  Widget build(BuildContext context) {
    Widget avatar = CircleAvatar(
      radius: 24,
      backgroundColor: backGroundColor,
      child: ClipOval(
        child: icon != null && icon!.isNotEmpty
            ? Stack(
          children: [
            ShimmerCircle(),
            Image.network(
              icon!,
              fit: BoxFit.cover,
              width: 48,
              height: 48,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return ShimmerCircle();
              },
              errorBuilder: (context, error, stackTrace) => const Icon(
                Icons.person,
                size: 24,
                color: CupertinoColors.black,
              ),
            ),
          ],
        )
            : const Icon(Icons.person, size: 24, color: CupertinoColors.black),
      ),
    );

    if (hasBorder) {
      return Container(
        padding: EdgeInsets.all(borderWidth),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: borderColor, width: borderWidth),
        ),
        child: avatar,
      );
    }

    return avatar;
  }
}
