import 'package:flutter/material.dart';

class GradientBorder extends StatelessWidget {
  final Widget child;
  final double strokeWidth;
  final List<Color> gradientColors;
  final double radius;
  final Gradient? gradient;

  const GradientBorder({
    Key? key,
    required this.child,
    this.strokeWidth = 2.0,
    this.gradientColors = const [
      Colors.blue,
      Colors.purple,
      Colors.red,
    ],
    this.radius = 8.0,
    this.gradient,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: gradient ?? LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(radius - strokeWidth),
        ),
        margin: EdgeInsets.all(strokeWidth),
        child: child,
      ),
    );
  }
}

// Alternative implementation with only border
class GradientBorderPainter extends CustomPainter {
  final double strokeWidth;
  final double radius;
  final List<Color> gradientColors;
  final Gradient? gradient;

  GradientBorderPainter({
    required this.strokeWidth,
    required this.radius,
    required this.gradientColors,
    this.gradient,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final rRect = RRect.fromRectAndRadius(
      rect,
      Radius.circular(radius),
    );

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..shader = gradient?.createShader(rect) ??
          LinearGradient(
            colors: gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ).createShader(rect);

    canvas.drawRRect(rRect, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

class GradientBorderContainer extends StatelessWidget {
  final Widget child;
  final double strokeWidth;
  final List<Color> gradientColors;
  final double radius;
  final Gradient? gradient;

  const GradientBorderContainer({
    Key? key,
    required this.child,
    this.strokeWidth = 2.0,
    this.gradientColors = const [
      Colors.blue,
      Colors.purple,
      Colors.red,
    ],
    this.radius = 8.0,
    this.gradient,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: GradientBorderPainter(
        strokeWidth: strokeWidth,
        radius: radius,
        gradientColors: gradientColors,
        gradient: gradient,
      ),
      child: Container(
        padding: EdgeInsets.all(strokeWidth),
        child: child,
      ),
    );
  }
}
