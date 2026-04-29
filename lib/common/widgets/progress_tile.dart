import 'package:flutter/material.dart';


class ProgressTile extends StatelessWidget {


  final Color tileColor ;

  const ProgressTile({super.key ,  required this.tileColor});

  @override
  Widget build(BuildContext context) {
    return   Container(
      width: 32,
      height: 4,
      decoration: ShapeDecoration(
        color: tileColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
      ),
    ) ;
  }
}
