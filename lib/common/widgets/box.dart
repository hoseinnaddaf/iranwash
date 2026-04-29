import 'package:flutter/material.dart';

class Box extends StatelessWidget {
  const Box({required this.height, required this.width , required this.color, super.key});

  final double height;
  final double width;
  final Color color ;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: color,
        borderRadius: const BorderRadius.all(Radius.circular(5.0)),
      ),
    );
  }
}