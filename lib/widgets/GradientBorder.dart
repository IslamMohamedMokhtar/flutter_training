import 'package:flutter/material.dart';

class GradientBorder extends StatelessWidget {
  final Widget child;
  final double strokeWidth;
  final List<Color> gradientColors;
  final double radius;
  final Gradient? gradient;
  final bool isCircular;

  const GradientBorder({
    Key? key,
    required this.child,
    this.strokeWidth = 2.0,
    this.gradientColors = const [Colors.blue, Colors.purple, Colors.red],
    this.radius = 8.0,
    this.gradient,
    this.isCircular = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final borderGradient =
        gradient ??
        LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );

    final outerDecoration = BoxDecoration(
      gradient: borderGradient,
      shape: isCircular ? BoxShape.circle : BoxShape.rectangle,
      borderRadius: isCircular ? null : BorderRadius.circular(radius),
    );

    final innerDecoration = BoxDecoration(
      color: Theme.of(context).scaffoldBackgroundColor,
      shape: isCircular ? BoxShape.circle : BoxShape.rectangle,
      borderRadius:
          isCircular ? null : BorderRadius.circular(radius - strokeWidth),
    );

    final borderClip =
        isCircular
            ? ClipOval(
              child: _buildContainers(outerDecoration, innerDecoration),
            )
            : ClipRRect(
              borderRadius: BorderRadius.circular(radius),
              child: _buildContainers(outerDecoration, innerDecoration),
            );

    return borderClip;
  }

  Widget _buildContainers(BoxDecoration outer, BoxDecoration inner) {
    return Container(
      decoration: outer,
      padding: EdgeInsets.all(strokeWidth),
      child: Container(decoration: inner, child: child),
    );
  }
}

class CircularGradientBorder extends StatelessWidget {
  final Widget child;
  final double strokeWidth;
  final Gradient gradient;
  final EdgeInsets innerPadding;

  const CircularGradientBorder({
    Key? key,
    required this.child,
    this.strokeWidth = 3.0,
    this.gradient = const LinearGradient(
      colors: [Colors.blue, Colors.purple, Colors.red],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    this.innerPadding = EdgeInsets.zero,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: Container(
        decoration: BoxDecoration(shape: BoxShape.circle, gradient: gradient),
        padding: EdgeInsets.all(strokeWidth),
        child: ClipOval(
          child: Container(
            padding: innerPadding,
            color: Theme.of(context).scaffoldBackgroundColor,
            child: child,
          ),
        ),
      ),
    );
  }
}
