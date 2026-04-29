
import 'package:flutter/material.dart';

import '../../config/app_colors.dart';

class CustomDivider extends StatelessWidget {
  final double width;
  final Color color;
  final double paddingTB;

  const CustomDivider({
    super.key,
    required this.width,
    required this.color,
    required this.paddingTB
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 1.0,
      margin: EdgeInsets.only(top: paddingTB , bottom: paddingTB),
      color: color,
    );
  }
}