import 'package:flutter/material.dart';
import 'GradientBorder.dart';
import 'circular_icon.dart';

class ProfilePictureWithCamera extends StatelessWidget {
  final double size;
  final double borderWidth;
  final double cameraButtonSize;
  final GestureTapCallback? onTap;

  const ProfilePictureWithCamera({
    super.key,
    this.size = 150.0,
    this.borderWidth = 4.0,
    this.cameraButtonSize = 40.0,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // Handle tap
      },
      child: Container(
        padding: EdgeInsets.all(16),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: borderWidth),
              ),
              child: CircularGradientBorder(
                child: CircularIconOnline(
                  icon:
                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTc9APxkj0xClmrU3PpMZglHQkx446nQPG6lA&s",
                  size: size - 2 * borderWidth,
                ),
                gradient: const LinearGradient(
                  colors: [Color(0xFFFD3177), Color(0xFFFF5E5E)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                innerPadding: EdgeInsets.all(4),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                width: cameraButtonSize,
                height: cameraButtonSize,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFFF5E5E),
                ),
                child: const Icon(
                  Icons.camera_alt_rounded,
                  size: 20,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
