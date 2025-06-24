import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:training_flutter/widgets/shimmer_circle.dart';

abstract class CircularIcon extends StatelessWidget {
  final Color backGroundColor;
  final Color borderColor;
  final double borderWidth;
  final double size;
  final bool hasBorder;

  const CircularIcon({
    super.key,
    this.backGroundColor = CupertinoColors.systemGrey4,
    this.borderColor = Colors.grey,
    this.borderWidth = 2.0,
    this.size = 48,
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
    super.size,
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
                    Image.network(
                      icon!,
                      fit: BoxFit.cover,
                      width: size,
                      height: size,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return ShimmerCircle(size: size);
                      },
                      errorBuilder:
                          (context, error, stackTrace) => Icon(
                            Icons.person,
                            size: size,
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
  final File? imageFile;

  const CircularIconOffline({
    super.key,
    this.icon,
    this.iconColor = CupertinoColors.black,
    this.imageFile,
    super.backGroundColor,
    super.borderColor,
    super.borderWidth,
    super.hasBorder,
    super.size,
  });

  @override
  Widget build(BuildContext context) {
    Widget content;

    if (imageFile != null) {
      content = ClipOval(
        child: Image.file(
          imageFile!,
          width: size,
          height: size,
          fit: BoxFit.cover,
        ),
      );
    } else {
      content = Icon(
        icon ?? Icons.ac_unit,
        color: iconColor,
        size: size * 0.6,
      );
    }

    Widget avatar = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backGroundColor,
        shape: BoxShape.circle,
      ),
      child: Center(child: content),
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
