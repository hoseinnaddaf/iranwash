import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText( {super.key,  required this.textContent});


  final String textContent;



  @override
  Widget build(BuildContext context) {
    return  Text(
          textContent,
          style: Theme.of(context).textTheme.bodyMedium,

        )   ;
  }
}