import 'package:flutter/material.dart';
import 'circular_icon.dart';

class ProfilePictureWithCamera extends StatelessWidget {
  const ProfilePictureWithCamera({super.key});

  @override
  Widget build(BuildContext context) {
    const double size = 150.0;
    const double borderWidth = 4.0;
    const double spacing = 6.0; // Gap between border and image
    const double cameraButtonSize = 40.0;

    return Stack(
      alignment: Alignment.center,
      children: [
        // Outer border with spacing
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white, // Real border color
              width: borderWidth,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(spacing),
            child: ClipOval(
              child: CircularIconOnline(
                icon: "data:image/jpeg;base64,...", // your image here
                size: size - 2 * (borderWidth + spacing),
              ),
            ),
          ),
        ),

        // Camera icon overlay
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
    );
  }
}
