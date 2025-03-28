import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:training_flutter/widgets/shimmer_circle.dart';

abstract class CircularIcon extends StatelessWidget {
  final Color backGroundColor;
  final Color borderColor;
  final double borderWidth;
  final bool hasBorder;

  const CircularIcon({
    super.key,
    this.backGroundColor = CupertinoColors.systemGrey4,
    this.borderColor = Colors.grey,
    this.borderWidth = 2.0,
    this.hasBorder = false,
  });
}

class CircularIconOnline extends CircularIcon {
  final String? icon;

  const CircularIconOnline({
    super.key,
    this.icon,
    super.backGroundColor,
    super.borderColor,
    super.borderWidth,
    super.hasBorder,
  });

  @override
  Widget build(BuildContext context) {
    Widget avatar = CircleAvatar(
      radius: 24,
      backgroundColor: backGroundColor,
      child: ClipOval(
        child:
            icon != null && icon!.isNotEmpty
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
                      errorBuilder:
                          (context, error, stackTrace) => const Icon(
                            Icons.person,
                            size: 24,
                            color: CupertinoColors.black,
                          ),
                    ),
                  ],
                )
                : const Icon(
                  Icons.person,
                  size: 24,
                  color: CupertinoColors.black,
                ),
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

class CircularIconOffline extends CircularIcon {
  final IconData? icon;
  final Color iconColor;

  const CircularIconOffline({
    super.key,
    this.icon,
    this.iconColor = CupertinoColors.black,
    super.backGroundColor,
    super.borderColor,
    super.borderWidth,
    super.hasBorder,
  });

  @override
  Widget build(BuildContext context) {
    Widget avatar = IntrinsicWidth(
      child: IntrinsicHeight(
        child: Container(
          decoration: BoxDecoration(
            color: backGroundColor,
            shape: BoxShape.circle,
          ),
          padding: EdgeInsets.all(10), // Adjust as needed
          child: Center(
            child: Icon(
              Icons.ac_unit,
              color: Colors.orange,
            ),
          ),
        ),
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
