import 'package:flutter/material.dart';

class Circle extends StatelessWidget {
  const Circle({required this.diameter, required this.color, super.key});

  final double diameter;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: diameter,
      width: diameter,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}