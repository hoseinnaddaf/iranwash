import 'package:flutter/material.dart';

import '../../config/app_colors.dart';

class InitialButton extends StatelessWidget {


  const InitialButton({super.key  , required this.onPress , required this.buttonText ,  required this.isButtonActive , required this.width });

  final void Function()? onPress;
  final String buttonText;
  final  bool isButtonActive ;
  final double width ;


  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPress ,
      child: Container(
        width: width,
        padding: EdgeInsets.only(right: 24,left: 24, top: 16,bottom: 16),
        decoration: BoxDecoration(
          color:  isButtonActive ? AppColors.primaryColor : AppColors.disableColor  ,
          borderRadius: const BorderRadius.all(Radius.circular(8)),
        ),
        child: Align(
          alignment: Alignment.center,
          child: Text(
            buttonText ,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(fontSize:16 ,
                color: isButtonActive ?  AppColors.backgroundColor : AppColors.white , height: 22/16,  fontWeight: FontWeight.w500 , letterSpacing: -0.41)
          ),
        ),
      ),
    );
  }
}
