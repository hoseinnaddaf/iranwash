import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../../config/app_colors.dart';

class LoadingButton extends StatelessWidget {


  const LoadingButton({super.key  ,required this.width });


  final double width ;


  @override
  Widget build(BuildContext context) {
    return InkWell(

      child: Container(
        width: width,
        padding: EdgeInsets.only(right: 24,left: 24, top: 14,bottom: 14),
        decoration: BoxDecoration(
          color:  AppColors.primaryColor  ,
          borderRadius: const BorderRadius.all(Radius.circular(8)),
        ),
        child: Align(
          alignment: Alignment.center,
          child: LoadingAnimationWidget.staggeredDotsWave(
              color: AppColors.gray500,
              size: 30)
        ),
      ),
    );
  }
}
