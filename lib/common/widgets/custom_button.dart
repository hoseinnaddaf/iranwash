import 'package:flutter/material.dart';

import 'custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton(
      {super.key, required this.buttonText,
        required this.buttonColor,
        required this.radius ,
        required this.onPress}) ;

  final void Function()? onPress;
  final String buttonText;
  final Color buttonColor;
  final double radius ;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(

              onPressed: onPress,
              style: ElevatedButton.styleFrom(
                backgroundColor: buttonColor ,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(radius),
                ),
                elevation: 3.0,
              ),
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: CustomText(textContent: buttonText )
              ),
            );
    }
}