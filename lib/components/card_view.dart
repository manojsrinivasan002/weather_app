import 'package:flutter/material.dart';

class CardView extends StatelessWidget {
  final Color? shadowColor;
  final Color? color;
  final ShapeBorder? shape;
  final EdgeInsetsGeometry? margin;
  final double? elevation;
  final Widget? child;
  const CardView({
    super.key,
    required this.shadowColor,
    required this.color,
    required this.shape,
    required this.margin,
    required this.elevation,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shadowColor: shadowColor,
      color: color,
      shape: shape,
      margin: margin,
      elevation: elevation,
      child: child,
    );
  }
}
